From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: 1.7.0 -> 1.8.1-1
Date: Mon, 11 Aug 2025 22:45:04 +0000
Message-ID: <432469.rc2268168315@nixpkgs.nixlore.dev>
In-Reply-To: <432469.rc2265259573@nixpkgs.nixlore.dev>
References: <432469@nixpkgs.nixlore.dev> <432469.rc2265259573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432469#discussion_r2268168315
X-GitHub-Login: fabaff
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

Thanks, for the hint about the patch.
