From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuklear: init at 4.13.3
Date: Mon, 19 Oct 2026 03:46:06 +0000
Message-ID: <575813.rc4310148739@nixpkgs.nixlore.dev>
In-Reply-To: <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
References: <575813@nixpkgs.nixlore.dev> <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575813#discussion_r4310148739
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuklear/package.nix b/pkgs/by-name/nu/nuklear/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = {
> +    description = "A single-header ANSI C immediate mode cross-platform GUI library";
> +    homepage = "https://immediate-mode-ui.github.io/Nuklear";
> +    license = with lib.licenses; [
> +      mit
> +      # OR
> +      unlicense

```suggestion
      publicDomain
```
