From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide: python3Packages fix mismatched hashes
Date: Sat, 03 Jan 2026 10:15:07 +0000
Message-ID: <471221.c3706947577@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3706947577
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/476540 indicates it may be github tarballs that have changed, please try checking the hashes with `forceFetchGit` or `fetchLFS` and see if they then match
