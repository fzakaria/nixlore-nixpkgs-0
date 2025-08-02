From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Sat, 02 Aug 2025 02:55:42 +0000
Message-ID: <429117.c3146158696@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3146158696
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked it out locally with cuda enabled, it still fails on the einops tests like in https://github.com/NixOS/nixpkgs/issues/406675 - although, probably fixes support for 5090s - I don't have one to test unfortunately

einops issue is open already https://github.com/NixOS/nixpkgs/issues/418240
