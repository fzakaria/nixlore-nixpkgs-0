From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Mon, 18 May 2026 07:44:22 +0000
Message-ID: <486645.c4475482599@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4475482599
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok well I didn't get it to work on devenv but I did manage to use this to build a package
Here's the [package](https://github.com/reakjra/omikuji/blob/ebc94dd60f53b48568cab45ee5c880b48a870aa6/packaging/nix/package/unwrapped.nix), it's a bit messy and could use some improvements and not sure if it'd be allowed in the nixpkgs but I'm using for a flake and it works
at least we got a workaround until nixpkgs' qmake gets fixed
