From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniroute: 3.8.53 -> 3.8.54
Date: Sun, 22 Nov 2026 19:40:50 +0000
Message-ID: <590496.c7084593651@nixpkgs.nixlore.dev>
In-Reply-To: <590496@nixpkgs.nixlore.dev>
References: <590496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590496#issuecomment-7084593651
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsbot are you sure the build was not aborted due to out of memory situations? I observed the build taking upwards of 30GB RAM, depending on the core count and parallelism. It builds just fine on my machines (those with sufficient RAM).
