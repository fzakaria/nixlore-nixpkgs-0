From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cooldown: init at 0.3.4
Date: Mon, 03 Aug 2026 18:49:16 +0000
Message-ID: <548659.rc3706841592@nixpkgs.nixlore.dev>
In-Reply-To: <548659.patch.ea61bc36d528@nixpkgs.nixlore.dev>
References: <548659@nixpkgs.nixlore.dev> <548659.patch.ea61bc36d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548659#discussion_r3706841592
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-cooldown/package.nix b/pkgs/by-name/ca/cargo-cooldown/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Cargo wrapper that enforces a cooldown window for freshly published registry crates for improved supply chain security";
> +    mainProgram = "cargo-cooldown";
> +    homepage = "https://github.com/dertin/cargo-cooldown";
> +    changelog = "https://github.com/dertin/cargo-cooldown/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; OR [
```
