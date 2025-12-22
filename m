From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bikeshed: 7.0.0 -> 7.0.5
Date: Mon, 22 Dec 2025 10:08:35 +0000
Message-ID: <470404.c3681356311@nixpkgs.nixlore.dev>
In-Reply-To: <470404@nixpkgs.nixlore.dev>
References: <470404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470404#issuecomment-3681356311
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what its worth, we could patch out the checking here: 

https://github.com/speced/bikeshed/blob/cf49c871cf52a1ef0437cd54b4387ed902e90fd1/bikeshed/__init__.py#L50

What do you think @matthiasbeyer ? They haven't answered yet, and I don't feel like bothering them either just to support nix, since the 'fix' is fairly simple.
