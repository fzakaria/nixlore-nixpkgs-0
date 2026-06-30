From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_pdfcpu:_0.12.1_=E2=86=92_0.13.0?=
Date: Tue, 30 Jun 2026 19:27:21 +0000
Message-ID: <536888.rc3501326529@nixpkgs.nixlore.dev>
In-Reply-To: <536888.rc3497135347@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev> <536888.rc3497135347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888#discussion_r3501326529
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
> @@ -33,12 +33,12 @@ buildGoModule (finalAttrs: {
>      postFetch = ''
>        cd "$out"
>        git rev-parse HEAD > $out/COMMIT
> -      git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE
> +      git log -1 --pretty=%cd --date=format:'%Y-%m-%d %H:%M:%S %Z' > $out/SOURCE_DATE

Mind having another look, @doronbehar? I've thought through the issue and think I've found a viable solution…
