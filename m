From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.plasticscm-client-core: improve eval failure
Date: Sun, 28 Dec 2025 15:27:24 +0000
Message-ID: <474447.c3694826445@nixpkgs.nixlore.dev>
In-Reply-To: <474447@nixpkgs.nixlore.dev>
References: <474447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474447#issuecomment-3694826445
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you put a `throw` fallback in `libgcc.lib` itself? I guess there are some other instances and it looks weird to add this pattern everywhere
