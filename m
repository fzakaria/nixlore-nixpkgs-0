From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.15.1 -> 0.16.0
Date: Fri, 27 Feb 2026 18:40:40 +0000
Message-ID: <490175.c3974469489@nixpkgs.nixlore.dev>
In-Reply-To: <490175@nixpkgs.nixlore.dev>
References: <490175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490175#issuecomment-3974469489
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out, upstream force-pushed the `v0.16.0` tag to (maybe among other things) reverting their `torch==2.10.0`dependency constraint and rolling back to `0.9.1`: [vllm-project/vllm@c86cdcb](https://github.com/vllm-project/vllm/commit/c86cdcbcd2d49c4d4cd38339315bacb1d8b2a1c0)

lol 10/10, I'm wondering why they use semver at all if they then decide to move the tags around later and force push..
