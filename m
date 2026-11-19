From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftilecut: init at 0.6
Date: Thu, 19 Nov 2026 22:50:17 +0000
Message-ID: <590613.rc4636167832@nixpkgs.nixlore.dev>
In-Reply-To: <590613.patch.cb7fafaab989@nixpkgs.nixlore.dev>
References: <590613@nixpkgs.nixlore.dev> <590613.patch.cb7fafaab989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590613#discussion_r4636167832
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftilecut/package.nix b/pkgs/by-name/pd/pdftilecut/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.6";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "oxplot";
> +    repo = "pdftilecut";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Since the Git tag exists, we might as well use it.
