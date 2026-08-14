From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll-krunner: init at ${recoll.version}
Date: Fri, 14 Aug 2026 14:46:02 +0000
Message-ID: <541568.rc3784722297@nixpkgs.nixlore.dev>
In-Reply-To: <541568.patch.b6130279e490@nixpkgs.nixlore.dev>
References: <541568@nixpkgs.nixlore.dev> <541568.patch.b6130279e490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541568#discussion_r3784722297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoll-krunner/package.nix b/pkgs/by-name/re/recoll-krunner/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  cmakeDir = "../kde/krunner";
> +
> +  __structuredAttrs = true;
> +  meta = {
> +    homepage = recoll.meta.homepage;
> +    description = "Krunner plugin for recoll";
> +    license = recoll.meta.license;

```suggestion
    inherit (recoll.meta( homepage license;
    description = "Krunner plugin for recoll";
```
