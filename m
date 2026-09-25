From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:06:12 +0000
Message-ID: <566475.rc4103450643@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.d143fbe45fda@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.d143fbe45fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103450643
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gramps-web/package.nix b/pkgs/by-name/gr/gramps-web/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Open source online genealogy system, the frontend of Gramps Web";
> +    homepage = "https://www.grampsweb.org/";
> +    changelog = "https://github.com/gramps-project/gramps-web/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ anthonyroussel ];

```suggestion
    maintainers = with lib.maintainers; [
    anthonyroussel
    jk
  ];
```
