From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlit-tui: 1.0.1 -> 1.0.2
Date: Mon, 12 Jan 2026 09:00:24 +0000
Message-ID: <472535.c3737486356@nixpkgs.nixlore.dev>
In-Reply-To: <472535@nixpkgs.nixlore.dev>
References: <472535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472535#issuecomment-3737486356
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v.1.26.1 has breaking changes that need to be addressed.

I have already prepared that update but I first need the merge of https://github.com/NixOS/nixpkgs/pull/478837. (I could also add it to the pythonRelaxDeps like they do in upstream but i'd prefer using the correct version)

As far as I can see, having a flake in the upstream doesn't prevent integration in nixpkgs, there are many examples (niri for instance). It's a choice of convenience over bleeding edge.
