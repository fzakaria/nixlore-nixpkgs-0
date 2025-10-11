From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spotify (Darwin)
Date: Sat, 11 Oct 2025 03:13:14 +0000
Message-ID: <450516.c3392845278@nixpkgs.nixlore.dev>
In-Reply-To: <450516@nixpkgs.nixlore.dev>
References: <450516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450516#issuecomment-3392845278
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time of merging, I manually verified the exact timestamp in the URL matched a snapshot, see: https://github.com/NixOS/nixpkgs/pull/443564#issuecomment-3304349184

It looks like `web.archive.org` sometimes deletes snapshots, I wonder if there's a good place we could put a backup like IPFS (maybe using `fetchurl` with an IPFS gateway)
