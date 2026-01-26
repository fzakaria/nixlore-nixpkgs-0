From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.8 -> 0.15.10
Date: Mon, 26 Jan 2026 16:58:48 +0000
Message-ID: <482647.c3800645353@nixpkgs.nixlore.dev>
In-Reply-To: <482647@nixpkgs.nixlore.dev>
References: <482647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482647#issuecomment-3800645353
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we might have to drop it?

The package works perfectly fine on my machine.

https://github.com/user-attachments/assets/fe4b6520-f3ca-4752-9882-d3c4fed5fe78

https://github.com/user-attachments/assets/c4ff8343-262b-4aef-a4eb-ab4bc6c77aba

I'm using `nix-darwin` which puts apps into `/Applications/Nix Apps`: https://github.com/nix-darwin/nix-darwin/blob/0fc4e7ac670a0ed874abacf73c4b072a6a58064b/modules/system/applications.nix#L85
It's worked that way since at least 24.11 so I can only assume you're either not using nix-darwin or your install is massively out of date.
