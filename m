From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kiro: fails to launch
Date: Mon, 10 Nov 2025 06:51:50 +0000
Message-ID: <459817.c3509717752@nixpkgs.nixlore.dev>
In-Reply-To: <459817@nixpkgs.nixlore.dev>
References: <459817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459817#issuecomment-3509717752
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue was caused by corrupted nix store paths, so I fixed it by `--repair` flag. Everything works fine now.
