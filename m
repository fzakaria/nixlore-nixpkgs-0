From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 16:35:54 +0000
Message-ID: <535319.rc3476035144@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476035144
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -73,18 +85,121 @@ in
> [...]
> +        options = {
> +          general = lib.mkOption {
>              description = ''
> -              A list of acquisition specifications, which define the data sources you want to be parsed.
> +              Settings for the main CrowdSec configuration file.
> 
> -              See <https://docs.crowdsec.net/docs/data_sources/intro> for details.
> +              Refer to the defaults at <https://github.com/crowdsecurity/crowdsec/blob/master/config/config.yaml>.

do they have stable versioned references we could generate based on the specific package version we use?
