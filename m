From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafanaPlugins.grafana-sentry-datasource: init at 2.2.1
Date: Tue, 26 Aug 2025 16:44:46 +0000
Message-ID: <435972.rc2301567196@nixpkgs.nixlore.dev>
In-Reply-To: <435972.rc2294886555@nixpkgs.nixlore.dev>
References: <435972@nixpkgs.nixlore.dev> <435972.rc2294886555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435972#discussion_r2301567196
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    x86_64-darwin = "sha256-yHgF+XmJXnJjfPwabs1dsrnWvssTmYpeZUXUl+gQxfM=";
> +    aarch64-darwin = "sha256-ysLXSKG7q/u70NynYqKKRlYIl5rkYy0AMoza3sQSPNM=";
> +  };
> +  meta = with lib; {
> +    description = "Integrate Sentry data into Grafana";
> +    license = licenses.asl20;
> +    maintainers = [ ];
> +    platforms = platforms.unix;

all the other plugins use `with lib;`  . This feels like unnecessary bikeshedding
