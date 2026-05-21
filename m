From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: split out CMake/Meson flag handling
Date: Thu, 21 May 2026 21:06:23 +0000
Message-ID: <518539.c4512772961@nixpkgs.nixlore.dev>
In-Reply-To: <518539@nixpkgs.nixlore.dev>
References: <518539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518539#issuecomment-4512772961
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also make a wrapper that supplies the crossfile & setup hook that gets rebuilt instead if compile times are a concern (doesn't have to be done in this PR)
