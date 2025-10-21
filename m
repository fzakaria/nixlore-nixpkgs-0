From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Tue, 21 Oct 2025 12:36:08 +0000
Message-ID: <447741.rc2448042576@nixpkgs.nixlore.dev>
In-Reply-To: <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev> <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741#discussion_r2448042576
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OCamlPro";
> +    repo = "ocp-index";
> +    tag = version;
> +    hash = "sha256-pv6aBJjRkibISpZEnlfyn72smcYEbZoPQoQH2p/JwH0=";
> +  };
> +
> +  strictDeps = true;

```suggestion
```

not needed anymore because `buildDunePackage` already enforces it
