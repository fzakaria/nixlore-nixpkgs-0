From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra, ghidra-bin: 11.3.2 -> 11.4.2
Date: Fri, 25 Jul 2025 10:25:25 +0000
Message-ID: <427883.c3117223195@nixpkgs.nixlore.dev>
In-Reply-To: <427883@nixpkgs.nixlore.dev>
References: <427883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427883#issuecomment-3117223195
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be better to do this in a separate PR? (BTW, there already is an open PR for that: #398970)

This is basically abandoned https://github.com/NixOS/nixpkgs/issues/408548#issuecomment-2899366176

As for a separate pr - these kinds of small changes usually take forever to review and merge into master, mainly due to limited availability of maintainers; when it gets reviewed, a new ghidra version might come out already. 

That's why I suggest including small changes (affecting the ghidra build process) in the version update pr.
