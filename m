From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: set pname
Date: Mon, 02 Feb 2026 21:12:46 +0000
Message-ID: <486246.c3837456418@nixpkgs.nixlore.dev>
In-Reply-To: <486246@nixpkgs.nixlore.dev>
References: <486246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486246#issuecomment-3837456418
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `name` attribute is still provided if this is your concern.
```sh
nix eval .#krita.name
"krita-5.2.14"

nix eval .#krita.pname
"krita"
```
