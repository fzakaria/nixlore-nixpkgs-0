From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Sat, 04 Apr 2026 04:20:08 +0000
Message-ID: <506315.rc3035097264@nixpkgs.nixlore.dev>
In-Reply-To: <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3035097264
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,308 @@
> [...]
> +    {
> +      inherit frontend pythonPath;
> +    };
> +
> +  meta = {
> +    description = "Open Source Inventory Management System";
> +    homepage = "https://inventree.org/";
> +    changelog = "https://github.com/inventree/inventree/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/inventree/inventree/blob/${src.tag}/CHANGELOG.md";
```
