From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.netsage-sankey-panel: init at 1.1.4
Date: Fri, 05 Dec 2025 13:58:19 +0000
Message-ID: <467213.rc2592789177@nixpkgs.nixlore.dev>
In-Reply-To: <467213.rc2590469823@nixpkgs.nixlore.dev>
References: <467213@nixpkgs.nixlore.dev> <467213.rc2590469823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467213#discussion_r2592789177
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
> @@ -0,0 +1,13 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin {
> +  pname = "netsage-sankey-panel";
> +  version = "1.1.4";
> +  zipHash = "sha256-z5Np45xdv3zXww+uvmMlN/brRgwT9yCjl+pNpWH7Ky4=";
> +  meta = with lib; {

fixed :)
