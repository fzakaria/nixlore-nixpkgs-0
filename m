From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfs-cli: init at 0.1.35
Date: Tue, 15 Sep 2026 04:24:12 +0000
Message-ID: <563336.rc4011911423@nixpkgs.nixlore.dev>
In-Reply-To: <563336.patch.f14dd36bf0c2@nixpkgs.nixlore.dev>
References: <563336@nixpkgs.nixlore.dev> <563336.patch.f14dd36bf0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563336#discussion_r4011911423
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs-cli/package.nix b/pkgs/by-name/ru/rustfs-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A S3-compatible command-line client written in Rust";
> +    homepage = "https://github.com/rustfs/cli";
> +    changelog = "https://github.com/rustfs/cli/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; OR [
```
