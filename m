From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Fri, 01 May 2026 08:15:26 +0000
Message-ID: <514826.rc3172573257@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3167953702@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3167953702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3172573257
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,218 @@
> [...]
> +        cp ${finalAttrs.src}/rust/yb-core/tests/fixtures/default.yaml  $out/default.yaml
> +      '';
> +    in
> +    {
> +      # Tier-2 NixOS VM integration test: runs yb-piv-harness against a virtual
> +      # smart card (vsmartcard-vpcd + piv-authenticator) inside a NixOS VM,
> +      # exercising the full PIV stack without physical hardware.
> +      tests.integration = testers.nixosTest {

I have put it in /pkgs/by-name/yb/yb/tests.nix
