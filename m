From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fanwood, aileron, go-font: use installFonts hook
Date: Sat, 09 May 2026 22:51:57 +0000
Message-ID: <518127.rc3214005390@nixpkgs.nixlore.dev>
In-Reply-To: <518127.patch.54b1986d4e2d@nixpkgs.nixlore.dev>
References: <518127@nixpkgs.nixlore.dev> <518127.patch.54b1986d4e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518127#discussion_r3214005390
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fanwood/package.nix b/pkgs/by-name/fa/fanwood/package.nix

`fanwood` does not build:

> Consider adding "webfont" to outputs to install woff/woff2 files.
> Alternatively, set dontInstallWebfonts to silence this.
