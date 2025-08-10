From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: 1.7.0 -> 1.8.1-1
Date: Sun, 10 Aug 2025 12:19:57 +0000
Message-ID: <432469.rc2265259573@nixpkgs.nixlore.dev>
In-Reply-To: <432469.patch.ece741069f07@nixpkgs.nixlore.dev>
References: <432469@nixpkgs.nixlore.dev> <432469.patch.ece741069f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432469#discussion_r2265259573
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
> @@ -32,6 +32,16 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  disabledTests = [
> +    "test_expose_metrics__default"
> +    "test_expose_metrics__default_client_set_exposed"
> +    "test_expose_metrics__labels_from_user_properties"
> +    "test_parse_metrics__nested_with_dash_in_metric_name"
> +    "test_metrics_escaping"
> +    "test_parse_metrics__value_is_list"
> +    "test_normalize_prometheus_metric_name"

document why these tests are disabled.
https://github.com/NixOS/nixpkgs/blob/aadb3e60ec5d2d9f3222ed58fa33c06df0c82802/pkgs/README.md?plain=1#L1072
