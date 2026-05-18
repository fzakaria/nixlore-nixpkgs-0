From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: split out CMake/Meson flag handling
Date: Mon, 18 May 2026 23:26:35 +0000
Message-ID: <518539.c4483105458@nixpkgs.nixlore.dev>
In-Reply-To: <518539@nixpkgs.nixlore.dev>
References: <518539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518539#issuecomment-4483105458
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but this was already the case for Meson (`env.hostPlatform = stdenv.targetPlatform.system;` is already present). Not in an essential way, for either of them: only the setup hooks are affected, which don’t need to be coupled to CMake/Meson themselves as we’ve previously discussed. I think the trade‐off there is okay given the various status quos.
