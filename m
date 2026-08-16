From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:59:45 +0000
Message-ID: <490985.rc3792696284@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792696284
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix

You'd have to double check, but I think I covered everything that needs to be added here in my PR comment. I would just drop everything while rebasing and copy the plugin stuff in afterwards to avoid merge conflicts. I can re-review once this is rebased.
