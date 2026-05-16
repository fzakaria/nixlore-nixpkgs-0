From: "asimpson" <asimpson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcx: init at 0.2.7
Date: Sat, 16 May 2026 01:25:34 +0000
Message-ID: <510670.rc3251755322@nixpkgs.nixlore.dev>
In-Reply-To: <510670.rc3251334761@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev> <510670.rc3251334761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670#discussion_r3251755322
X-GitHub-Login: asimpson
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

Done, thanks!
