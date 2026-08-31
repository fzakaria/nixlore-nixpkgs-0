From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wepwolf: init at 1.2.0
Date: Mon, 31 Aug 2026 13:10:40 +0000
Message-ID: <558311.rc3894738539@nixpkgs.nixlore.dev>
In-Reply-To: <558311.patch.e5efa3930349@nixpkgs.nixlore.dev>
References: <558311@nixpkgs.nixlore.dev> <558311.patch.e5efa3930349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558311#discussion_r3894738539
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wepwolf/package.nix b/pkgs/by-name/we/wepwolf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [ "wepwolf_docs" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Tool for offline, passive WEP key recovery from 802.11 captures";
> +    homepage = "https://github.com/StrongWind1/WEPWolf";
> +    changelog = "https://github.com/StrongWind1/WEPWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/StrongWind1/WEPWolf/releases/${finalAttrs.src.tag}";
```
https://github.com/StrongWind1/WEPWolf/blob/4d4482bd4f637eea8b152f074b6eaad1a9ac2d94/changelog.md (the link corresponding to v1.2.0) doesn't exist.
