From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convertx: init at 0.17.0
Date: Fri, 30 Jan 2026 15:54:37 +0000
Message-ID: <483429.rc2746906132@nixpkgs.nixlore.dev>
In-Reply-To: <483429.patch.9d6f8f204dc1@nixpkgs.nixlore.dev>
References: <483429@nixpkgs.nixlore.dev> <483429.patch.9d6f8f204dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483429#discussion_r2746906132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  meta = {
> +    description = "Self-hosted online file converter";
> +    homepage = "https://github.com/C4illin/ConvertX/tree/main";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.linux;
> +    changelog = "https://github.com/C4illin/ConvertX/blob/main/CHANGELOG.md";
> +    mainProgram = pname;

```suggestion
    mainProgram = "convertx";
```
