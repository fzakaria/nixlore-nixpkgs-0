From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 12 Dec 2025 07:34:43 +0000
Message-ID: <467970.c3645277794@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#issuecomment-3645277794
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remove hanging scripts

I don’t know about that… the tooling for editing these files is much better as separate files vs. putting them in the Nix trivial builders as a magic string (plus these script builders introduce Bash which most of these scripts don’t need). The Git fetcher even references the prefetcher.
