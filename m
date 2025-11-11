From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Tue, 11 Nov 2025 06:42:22 +0000
Message-ID: <456143.c3515217788@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3515217788
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS/golang You probably have an opinion here as well. If you were to accept the kubernetes-golang option, I would suggest buildGoModuleKubernetes (or something like that, rather than buildGo1246Module)

I'm not in favor of it. How would security updates work for such pinned patch versions? How would we argue other packages aren't allowed to bring their own Go toolchain, too?
