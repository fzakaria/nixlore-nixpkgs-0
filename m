From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:30:19 +0000
Message-ID: <430180.rc2251076405@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251076405
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-modbus-exporter/package.nix b/pkgs/by-name/pr/prometheus-modbus-exporter/package.nix
> @@ -37,8 +37,8 @@ buildGoModule (finalAttrs: {
>  
>    meta = {
>      changelog = "https://github.com/richih/modbus_exporter/releases/tag/v${finalAttrs.version}";
> -    homepage = "https://github.com/richih/modbus_exporter";
> -    description = "Exporter which retrieves stats from a modbus system and exports them via HTTP for Prometheus consumption";
> +    homepage = "https://paepcke.de/modbus_exporter";

This URL gives me a 404.

Also, since this is a PR about descriptions, I think the changed URL should be separately, otherwise it's easily lost in the huge number of changes.
