From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Mon, 16 Feb 2026 08:02:39 +0000
Message-ID: <490489.c3906985722@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-3906985722
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not specific to `homepage-dashboard` but rather an issue with how `pkgs.formats.yaml.generate` creates YAML. For example, I had to do [my own YAML generation](https://github.com/parthiv-krishna/nix-config/blob/3353412a98e3c3fed481be6ccaa904f5af8009c8/system/common/modules/selfhosted/authelia.nix#L147) to handle [very similar syntax for Authelia secrets](https://www.authelia.com/configuration/methods/secrets/), though I'm not super happy with the way I did this. Let me think about other ways to work around this.
