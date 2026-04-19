From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 18:29:33 +0000
Message-ID: <511413.rc3107302765@nixpkgs.nixlore.dev>
In-Reply-To: <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3107302765
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -28,9 +29,59 @@ let
> [...]
>    options = {
> +    requiredFeatures = mkOption {
> +      description = "Builder features that are required for running this test.";
> +      example = lib.literalExpression ''
> +        {
> +                cuda = true;
> +                devnet = mkForce false;
> +              }'';

Probably because what I sent you was too compact.

```suggestion
        {
          cuda = true;
          devnet = mkForce false;
        }
      '';
```
