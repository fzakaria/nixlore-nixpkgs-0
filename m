From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustaceanvim
Date: Sat, 14 Nov 2026 22:42:25 +0000
Message-ID: <588378.c6885352901@nixpkgs.nixlore.dev>
In-Reply-To: <588378@nixpkgs.nixlore.dev>
References: <588378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588378#issuecomment-6885352901
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably be fixed when https://github.com/mrcjkb/rustaceanvim/pull/1190 lands in nixpkgs.
In the meantime, we could add the patch in the luaPackages overlays if it fails most builds.
