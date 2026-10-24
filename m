From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uu-grep: init at 0.2.0
Date: Sat, 24 Oct 2026 19:53:26 +0000
Message-ID: <578261.rc4368318012@nixpkgs.nixlore.dev>
In-Reply-To: <578261.patch.526969d5640c@nixpkgs.nixlore.dev>
References: <578261@nixpkgs.nixlore.dev> <578261.patch.526969d5640c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578261#discussion_r4368318012
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uu-grep/package.nix b/pkgs/by-name/uu/uu-grep/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-mVdepwWeAAgbyeZdKwUVhIFJN1fVfx0iMzH0yDdZy8A=";
> +  };
> +
> +  cargoHash = "sha256-yzdvdpesG8DhArCaiGvIvEd+oItDrSOMxioGmPcApxg=";
> +
> +  meta = {
> +    changelog = "https://github.com/uutils/grep/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/uutils/grep/releases/tag/${finalAttrs.src.tag}";
```
