From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] louvain-community, arjun-cnf: fix build with cmake4
Date: Wed, 22 Oct 2025 14:37:42 +0000
Message-ID: <454506.c3432706147@nixpkgs.nixlore.dev>
In-Reply-To: <454506@nixpkgs.nixlore.dev>
References: <454506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454506#issuecomment-3432706147
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't fail if upstream updates the minimum required version, so using substituteInPlace is preferred. 

I am doing many of those cmake4 fixes so if I skipped updating the package it is probably because it wasn't a quick update. 

You are welcome to open a PR with the update and rebase after this is merged or I can simply remove the patches for it. I am okay with either approach.
