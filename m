From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 16:19:31 +0000
Message-ID: <427944.c3180108652@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3180108652
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wulfsta building for exclusively gfx9-generic as local target should be better now. CK still won't build but it's marked broken, MIOpen should skip depending on it in that case.

Still a problem for torch which has a hard dep on it, a patch to get CK to do a header only or no kernel build would help with building for gfx9-generic only. I may try to add that later. We have a similar workaround for hipblaslt.
