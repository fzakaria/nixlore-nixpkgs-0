From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Fri, 24 Oct 2025 04:28:00 +0000
Message-ID: <454559.c3440994142@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#issuecomment-3440994142
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done Coulid shrink them to one-liners like
> 
> ```python
> { python3Packages }: with python3Packages; toPythonApplication ble-serial
> ```
> 
> but i don't think it worth it

Decided to do that, -2 lines for 400 packages seems big enough and thats how they were done in all-packages.nix
