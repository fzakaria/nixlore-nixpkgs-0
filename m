From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hipblaslt: stop inlining war and peace in asm comments
Date: Fri, 10 Oct 2025 15:49:20 +0000
Message-ID: <449985.c3390876302@nixpkgs.nixlore.dev>
In-Reply-To: <449985@nixpkgs.nixlore.dev>
References: <449985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449985#issuecomment-3390876302
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still needs way too much space with the patch, but it reduces it enough that it should pass on hydra. Talked with @mweinelt 

If you're trying to build this locally make sure you have 160GB free wherever your nix build temp dirs end up.
