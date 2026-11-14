From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Sat, 14 Nov 2026 21:51:26 +0000
Message-ID: <570639.c6884746318@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6884746318
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uuf... libbpf and not even pahole?

Since it fails at build and not runtime it's probably bisectable further and I can report to the bpf@ list -- if you have time it'd be great to try to build your own pahole with various versions of libbpf for the build (rebuilding the whole system is way too exspensive)
I'd also check libbpf master already isn't fixed just in case.

If you don't have time I'll try to get around to it when life allows, might take a bit...
