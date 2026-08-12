From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyan-skillfish-governor-smu: init at 0.4.12
Date: Wed, 12 Aug 2026 12:22:12 +0000
Message-ID: <551858.rc3766340172@nixpkgs.nixlore.dev>
In-Reply-To: <551858.patch.80967a78fac6@nixpkgs.nixlore.dev>
References: <551858@nixpkgs.nixlore.dev> <551858.patch.80967a78fac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551858#discussion_r3766340172
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix b/pkgs/by-name/cy/cyan-skillfish-governor-smu/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    install -Dm644 default-config.toml \
> +      $out/share/cyan-skillfish-governor-smu/default-config.toml
> +  '';
> +
> +  meta = {
> +    description = "SMU-based GPU governor for the AMD Cyan Skillfish APU (ASRock BC-250)";
> +    homepage = "https://github.com/filippor/cyan-skillfish-governor";

```suggestion
    homepage = "https://github.com/filippor/cyan-skillfish-governor";
    changelog = "https://github.com/filippor/cyan-skillfish-governor/releases/tag/${finalAttrs.src.tag}";
```
