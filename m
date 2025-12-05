From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 09:58:10 +0000
Message-ID: <467982.rc2592084406@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#discussion_r2592084406
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  passthru.tests = { inherit (nixosTests.prometheus-exporters) speedtest; };
> +
> +  meta = {
> +    homepage = "https://github.com/caarlos0/speedtest-exporter";
> +    description = "Exports speedtests as prometheus metrics";
> +    mainProgram = "speedtest-exporter";
> +    maintainers = with lib.maintainers; [ emaiax ];
> +    license = lib.licenses.free;

the license is Apache
```suggestion
    license = lib.licenses.asl20;
```
