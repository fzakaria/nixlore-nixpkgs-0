From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 02 Aug 2026 23:42:45 +0000
Message-ID: <479026.rc3700618823@nixpkgs.nixlore.dev>
In-Reply-To: <479026.patch.9b41094db005@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev> <479026.patch.9b41094db005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#discussion_r3700618823
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      --replace-fail "https://github.com/rolandoislas/drc-hostap.git" "${hostap}" \
> +      --replace-fail "--branch master" "--branch fetchgit"
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "A software clone of the Wii U gamepad for Linux";

```suggestion
    description = "Software clone of the Wii U gamepad for Linux";
```
Whoops, missed this.

nit: `meta.description` can't begin with an article
