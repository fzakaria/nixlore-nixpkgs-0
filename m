From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule doesn't work in modules with old semantics + up-to-date dependencies
Date: Sun, 05 Apr 2026 12:24:10 +0000
Message-ID: <506926.c4188810700@nixpkgs.nixlore.dev>
In-Reply-To: <506926@nixpkgs.nixlore.dev>
References: <506926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506926#issuecomment-4188810700
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you an example package/reproducer for that? The linked Go issue reads as if [`proxyVendor = true;`](https://nixos.org/manual/nixpkgs/unstable/#var-go-proxyVendor) on buildGoModule would work in these cases?
