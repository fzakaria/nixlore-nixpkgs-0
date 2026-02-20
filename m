From: "rwyattwalker" <rwyattwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 21:57:00 +0000
Message-ID: <488750.rc2835255298@nixpkgs.nixlore.dev>
In-Reply-To: <488750.rc2830850079@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.rc2830850079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2835255298
X-GitHub-Login: rwyattwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,153 @@
> [...]
> +          type = lib.types.str;
> +          description = "Fleet Server URL";
> +        };
> +        es = lib.mkOption {
> +          type = lib.types.str;
> +          description = "URL or IP Address for Elasticsearch";
> +        };
> +        serviceToken = lib.mkOption {

Updated to use a string to a path to not copy the file to the nix store
