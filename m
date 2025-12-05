From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 10:30:02 +0000
Message-ID: <467982.rc2592184020@nixpkgs.nixlore.dev>
In-Reply-To: <467982.rc2592119541@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev> <467982.rc2592119541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#discussion_r2592184020
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  vendorHash = "sha256-KshKcOZOIrvjJ1vW/zuKo7yhrC4BGWial+AoYNXADGk=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.builtBy=nixpkgs"
> +    "-X main.commit=unknown"
> +    "-X main.date=unknown"

There are other compiled packages that I used as examples:

- https://github.com/emaiax/nixpkgs/blob/prometheus-speedtest-exporter/pkgs/by-name/pr/prometheus-alertmanager/package.nix
- https://github.com/emaiax/nixpkgs/blob/prometheus-speedtest-exporter/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
- https://github.com/emaiax/nixpkgs/blob/prometheus-speedtest-exporter/pkgs/by-name/pr/prometheus-node-exporter/package.nix
