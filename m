From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoptodesk: init at 1.46.90
Date: Sat, 28 Feb 2026 19:39:03 +0000
Message-ID: <495142.rc2867808205@nixpkgs.nixlore.dev>
In-Reply-To: <495142.patch.7cb4c2a2efb9@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev> <495142.patch.7cb4c2a2efb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142#discussion_r2867808205
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoptodesk/package.nix b/pkgs/by-name/ho/hoptodesk/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    hash = "sha256-1v+TODpUsYQqMVSzGModmpNcisMWjLwrx93Kz/D/QXA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    copyDesktopItems
> +    dpkg
> +    makeWrapper

```suggestion
```
It was not actually used
