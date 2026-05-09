From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.av: fix build
Date: Sat, 09 May 2026 17:18:47 +0000
Message-ID: <518348.c4413097020@nixpkgs.nixlore.dev>
In-Reply-To: <518348@nixpkgs.nixlore.dev>
References: <518348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518348#issuecomment-4413097020
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was worried about

> Save space by removing libaom (av1 encoder/decoder); dav1d, stvav1, and hardware, are available alternatives.

but I can't find any commit/issue/PR or anything in the upstream diff about it. Even `pyav --codecs` still shows it.
