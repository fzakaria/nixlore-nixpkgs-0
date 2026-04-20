From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Mon, 20 Apr 2026 15:50:10 +0000
Message-ID: <511413.rc3111926024@nixpkgs.nixlore.dev>
In-Reply-To: <511413.rc3108252527@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.rc3108252527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3111926024
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -28,9 +29,62 @@ let
>      */
>      f:
>      lib.mkOverride (opt.highestPrio - 1) (f opt.value);
> +
> +  requiredFeaturesModuleType = {
> +    freeformType = types.attrsOf types.bool;
> +    options = {
> +      devnet = mkOption {

Yes, a followup PR sounds great! Just let me know if you'd like to do it, or have me take it on.
