From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual-textarea: 0.15.0 -> 0.16.0
Date: Mon, 20 Oct 2025 21:08:17 +0000
Message-ID: <453997.c3423725937@nixpkgs.nixlore.dev>
In-Reply-To: <453997@nixpkgs.nixlore.dev>
References: <453997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453997#issuecomment-3423725937
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `harlequin` (runtime error): `InvalidQueryFormat: Unable to parse '#' as a query; check for syntax errors`

Edit: never mind, this issue only happened when I ran it from the nixpkgs-review shell, it works on this branch (which is based on a 37 minute old commit), isn't nixpkgs-review rebasing onto master?
