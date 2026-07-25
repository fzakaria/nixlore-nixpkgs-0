From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sat, 25 Jul 2026 15:00:47 +0000
Message-ID: <540913.c5078959169@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-5078959169
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @sternenseemann, I've removed the explicit `enableCabalFlag` changes and left just the `postInstall` check asserting `+lua`/`+server`. I also added the `FIXME` comment @MattSturgeon wanted, and squashed to a single commit.
