From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: fix meta platforms
Date: Sat, 20 Dec 2025 10:46:32 +0000
Message-ID: <472666.rc2637038503@nixpkgs.nixlore.dev>
In-Reply-To: <472666.patch.fabb15968660@nixpkgs.nixlore.dev>
References: <472666@nixpkgs.nixlore.dev> <472666.patch.fabb15968660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472666#discussion_r2637038503
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -28,6 +28,15 @@ let
> [...]
>        w-lfchen
>      ];
> +
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ]
> +    ++ [

```suggestion
```
