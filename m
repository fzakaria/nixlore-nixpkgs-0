From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cli: init at 0.211.0
Date: Wed, 01 Jul 2026 17:46:20 +0000
Message-ID: <537432.rc3508011822@nixpkgs.nixlore.dev>
In-Reply-To: <537432.patch.765e8e33c776@nixpkgs.nixlore.dev>
References: <537432@nixpkgs.nixlore.dev> <537432.patch.765e8e33c776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537432#discussion_r3508011822
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cli/package.nix b/pkgs/by-name/wh/whisper-cli/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Give your agent a real, routable Whisper IPv6 identity in one command";
> +    homepage = "https://whisper.online";
> +    changelog = "https://github.com/whisper-sec/whisper-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/whisper-sec/whisper-cli/releases/tag/${finalAttrs.src.tag}";
```
