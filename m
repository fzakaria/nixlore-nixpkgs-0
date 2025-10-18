From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Sat, 18 Oct 2025 02:26:55 +0000
Message-ID: <453075.rc2441530504@nixpkgs.nixlore.dev>
In-Reply-To: <453075.patch.94cb2baf0b43@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev> <453075.patch.94cb2baf0b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075#discussion_r2441530504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/tailscale.nix b/nixos/modules/services/monitoring/prometheus/exporters/tailscale.nix

`meta.maintainers` missing, though I'm not sure you can specify that for Prometheus exporters
