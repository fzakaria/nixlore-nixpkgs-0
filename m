From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedr: init at 0.5.0
Date: Mon, 23 Mar 2026 19:59:39 +0000
Message-ID: <502685.rc2977276167@nixpkgs.nixlore.dev>
In-Reply-To: <502685.patch.923800bbb829@nixpkgs.nixlore.dev>
References: <502685@nixpkgs.nixlore.dev> <502685.patch.923800bbb829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502685#discussion_r2977276167
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feedr/package.nix b/pkgs/by-name/fe/feedr/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "--skip=test_reddit_style_atom_feeds"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "A feature-rich terminal-based RSS/Atom feed reader written in Rust";

```suggestion
    description = "Feature-rich terminal-based RSS/Atom feed reader written in Rust";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
