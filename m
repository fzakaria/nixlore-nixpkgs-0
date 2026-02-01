From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx-cli: init at 1.0.1
Date: Sun, 01 Feb 2026 14:26:10 +0000
Message-ID: <485133.rc2751300876@nixpkgs.nixlore.dev>
In-Reply-To: <485133.patch.945cb78e3ac6@nixpkgs.nixlore.dev>
References: <485133@nixpkgs.nixlore.dev> <485133.patch.945cb78e3ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485133#discussion_r2751300876
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styx-cli/package.nix b/pkgs/by-name/st/styx-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # These tests don't like nix's build environment
> +    "--skip=error::tests::test_missing_field_diagnostic"
> +    "--skip=error::tests::test_unknown_field_diagnostic"
> +    "--skip=error::tests::test_ariadne_config_respects_no_color_env"
> +    "--skip=error::tests::test_invalid_scalar_diagnostic"
> +  ];
> +
> +  updateScript = nix-update-script {

```suggestion
  passthru.updateScript = nix-update-script {
```
