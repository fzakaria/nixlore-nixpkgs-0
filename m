From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmet-language-server: 2.6.1 -> 2.7.0
Date: Sun, 27 Jul 2025 08:07:08 +0000
Message-ID: <428672.c3124202769@nixpkgs.nixlore.dev>
In-Reply-To: <428672@nixpkgs.nixlore.dev>
References: <428672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428672#issuecomment-3124202769
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading from cache didn't work for me:
```console
~ ❯ nix-store -r /nix/store/nqsbs6dvji819fdk70825b6jsn7vz78n-emmet-language-server-2.7.0 \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
  --option trusted-public-keys '
  nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
don't know how to build these paths:
  /nix/store/nqsbs6dvji819fdk70825b6jsn7vz78n-emmet-language-server-2.7.0
error: build of '/nix/store/nqsbs6dvji819fdk70825b6jsn7vz78n-emmet-language-server-2.7.0' failed
```
