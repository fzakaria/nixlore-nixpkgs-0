From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_m1n1:_1.4.21_=E2=86=92_1.5.0;_add_check_phase;_?= =?utf-8?q?add_branding?=
Date: Wed, 06 Aug 2025 00:35:20 +0000
Message-ID: <430738.c3157036936@nixpkgs.nixlore.dev>
In-Reply-To: <430738@nixpkgs.nixlore.dev>
References: <430738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430738#issuecomment-3157036936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split up the commits that update the package and adds the tests. I also added an additional commit that implements branding. By default, m1n1 will be built with a Nix custom logo controlled by the `withBranding` custom package argument.

I've tested this and the custom Nix logo does appear.
