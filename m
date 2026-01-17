From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add --use-host-network option
Date: Sat, 17 Jan 2026 15:16:59 +0000
Message-ID: <447155.c3763998336@nixpkgs.nixlore.dev>
In-Reply-To: <447155@nixpkgs.nixlore.dev>
References: <447155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447155#issuecomment-3763998336
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't quite work:
```console
nixpkgs ❯ nix build ".#nixos-container"
nixpkgs ❯ sudo ./result/bin/nixos-container create n8n --config-file n8n.nix --use-host-network
using host network
nixpkgs ❯ sudo ./result/bin/nixos-container start n8n
Failed to start container@n8n.service: Unit container@n8n.service not found.
/nix/store/hlhxdc5zmxlizvz3a5iw225k1vxkhf4n-nixos-container/bin/nixos-container: failed to start container
nixpkgs ❯ result/bin/nixos-container list
n8n
```
