From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] glibc: 2.42-84 -> 2.44-25
Date: Mon, 21 Sep 2026 22:59:17 +0000
Message-ID: <557451.c5768679271@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451#issuecomment-5768679271
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Julia, both 1.11 and 1.12 seems broken, cc @NickCao @joshniemela @thomasjm @taranarmo

This is upstream bug https://github.com/JuliaLang/julia/issues/62683, already fixed and backported to stable branches, we can carry these patches.
