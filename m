From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Fri, 06 Feb 2026 01:26:43 +0000
Message-ID: <487341.c3857315490@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-3857315490
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still trying to get `pyxdia` working on aarch64-darwin, but I'm marking it as broken for the time being. There is no loss in functionality for cle/angr as we weren't building it at all before.

Also, do you know of a way to avoid using the python package in the current directory (for pytest) instead of changing directories?
