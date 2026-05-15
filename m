From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcx: init at 0.2.7
Date: Fri, 15 May 2026 22:34:13 +0000
Message-ID: <510670.rc3251334761@nixpkgs.nixlore.dev>
In-Reply-To: <510670.patch.e03c858e5097@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev> <510670.patch.e03c858e5097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670#discussion_r3251334761
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Grafana Cloud CLI";
> +    homepage = "https://github.com/grafana/gcx";
> +    changelog = "https://github.com/grafana/gcx/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/grafana/gcx/releases/tag/${finalAttrs.src.tag}";
```
