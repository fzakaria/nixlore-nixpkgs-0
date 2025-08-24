From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 24 Aug 2025 12:59:13 +0000
Message-ID: <427944.c3218089369@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3218089369
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should I feel bad about all the places I'm adding missing include dirs with cxxflags and haven't made an upstream fix yet 😭

Nah it's C++'s fault for not adopting a module system (yet) and AMD's fault for not rewriting ROCm in Rust when they had a chance pre ROCm 5 /s
