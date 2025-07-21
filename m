From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: init at 0.11.3
Date: Mon, 21 Jul 2025 17:37:20 +0000
Message-ID: <427168.rc2219840626@nixpkgs.nixlore.dev>
In-Reply-To: <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
References: <427168@nixpkgs.nixlore.dev> <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427168#discussion_r2219840626
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      - benchtool: A powerful YAML driven tool for benchmarking Cortex write and query API.
> +      - cortextool: Interacts with user-facing Cortex APIs and backend storage components.
> +      - logtool: Tool which parses Cortex query-frontend logs and formats them for easy analysis.
> +      - e2ealerting: Tool that helps measure how long an alert takes from scrape of sample to Alertmanager notification delivery.
> +    '';
> +    homepage = "https://github.com/grafana/cortex-tools";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ videl ];

Should probably add a `platforms` attribute since it is looks like windows, darwin, and linux, while the default go platforms are linux, wasi, darwin, and freebsd.
