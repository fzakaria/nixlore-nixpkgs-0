From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 11 Oct 2026 16:27:29 +0000
Message-ID: <572622.rc4242314926@nixpkgs.nixlore.dev>
In-Reply-To: <572622.r5484045834@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.r5484045834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4242314926
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9614,6 +9614,8 @@ with pkgs;
>      withLibglut = false;
>    };
>  
> +  craftFonts = callPackage ../by-name/cr/craft-fonts/package.nix { };
> +

```suggestion
```
Editing `all-packages.nix` is unnecessary. Please refer to [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
