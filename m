From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-containers: bindMounts fails with paths containing spaces
Date: Thu, 22 Jan 2026 10:58:05 +0000
Message-ID: <482452.c3783781635@nixpkgs.nixlore.dev>
In-Reply-To: <482452@nixpkgs.nixlore.dev>
References: <482452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482452#issuecomment-3783781635
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be fixable with additional (escaped) quoting for the paths here: https://github.com/NixOS/nixpkgs/blob/3ceaaa8bc963ced4d830e06ea2d0863b6490ff03/nixos/modules/virtualisation/nixos-containers.nix#L392
