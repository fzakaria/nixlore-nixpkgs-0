From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.10 -> 1.10.11
Date: Mon, 27 Apr 2026 09:05:32 +0000
Message-ID: <498871.c4325634207@nixpkgs.nixlore.dev>
In-Reply-To: <498871@nixpkgs.nixlore.dev>
References: <498871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498871#issuecomment-4325634207
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it fails on new x86 CPUs due to old bundled OpenBLAS which fails to determine the chip (without version bump also fails on my side). Testing other versions and possible fix locally.

Upstream issue https://github.com/JuliaLang/julia/issues/61671

Actually the issue is not invented by this update so I believe this could be merged safely.
cc @wegank @thomasjm @NickCao
