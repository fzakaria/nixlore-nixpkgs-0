From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wepwolf: init at 1.2.0
Date: Tue, 01 Sep 2026 06:10:44 +0000
Message-ID: <558311.rc3901260109@nixpkgs.nixlore.dev>
In-Reply-To: <558311.rc3894738539@nixpkgs.nixlore.dev>
References: <558311@nixpkgs.nixlore.dev> <558311.rc3894738539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558311#discussion_r3901260109
X-GitHub-Login: fabaff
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

Hmm, wired. The link works fine for me.

```bash
$ curl -s -o /dev/null -w "%{http_code}" https://github.com/StrongWind1/WEPWolf/blob/v1.2.0/CHANGELOG.md
200
```
