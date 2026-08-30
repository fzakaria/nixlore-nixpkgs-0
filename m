From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-rabbit: init at 2.1.1
Date: Sun, 30 Aug 2026 22:20:38 +0000
Message-ID: <550543.rc3890698830@nixpkgs.nixlore.dev>
In-Reply-To: <550543.patch.74cc184924ab@nixpkgs.nixlore.dev>
References: <550543@nixpkgs.nixlore.dev> <550543.patch.74cc184924ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550543#discussion_r3890698830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-rabbit/package.nix b/pkgs/by-name/sp/space-rabbit/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Instant space switching on macOS.";
> +    homepage = "https://github.com/tahul/space-rabbit";
> +    changelog = "https://github.com/tahul/space-rabbit/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/tahul/space-rabbit/releases/tag/${finalAttrs.src.tag}";
```
