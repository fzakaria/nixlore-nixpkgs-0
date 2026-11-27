From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssuika: init at 0-unstable-2026-06-30
Date: Fri, 27 Nov 2026 23:02:59 +0000
Message-ID: <567647.rc4724268904@nixpkgs.nixlore.dev>
In-Reply-To: <567647.patch.88374e2547be@nixpkgs.nixlore.dev>
References: <567647@nixpkgs.nixlore.dev> <567647.patch.88374e2547be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567647#discussion_r4724268904
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssuika/package.nix b/pkgs/by-name/ss/ssuika/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    mainProgram = "ssuika";
> +    description = "Free Suika game alternative";
> +    homepage = "https://codeberg.org/nzuum/ssuika;";

```suggestion
    homepage = "https://codeberg.org/nzuum/ssuika";
```
