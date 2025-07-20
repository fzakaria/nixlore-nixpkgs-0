From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_5_4.perf: fix build with gcc14
Date: Sun, 20 Jul 2025 15:50:33 +0000
Message-ID: <426966.c3094614254@nixpkgs.nixlore.dev>
In-Reply-To: <426966@nixpkgs.nixlore.dev>
References: <426966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426966#issuecomment-3094614254
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to keep ancient perf around? It's backwards compatible, just flag it broken and build it from linuxPackages_latest. Honestly, why is it even _in_ linuxPackages.
