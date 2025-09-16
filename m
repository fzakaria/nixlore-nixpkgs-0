From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Tue, 16 Sep 2025 05:01:17 +0000
Message-ID: <439591.rc2350792376@nixpkgs.nixlore.dev>
In-Reply-To: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2350792376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Offline & Cross-platform beatoraja lamp viewer and more";
> +    homepage = "https://github.com/Catizard/lampghost";
> +    changelog = "https://github.com/Catizard/lampghost/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    mainProgram = "${pname}";

```suggestion
    mainProgram = "lampghost";
```
Do not abuse variables. There is no corresponding relationship between pname and mainProgram, and the same applies to the use of other pnames.
