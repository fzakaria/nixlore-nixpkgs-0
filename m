From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross: Fix shebang of installed python scripts
Date: Tue, 18 Nov 2025 20:32:05 +0000
Message-ID: <462993.c3549481363@nixpkgs.nixlore.dev>
In-Reply-To: <462993@nixpkgs.nixlore.dev>
References: <462993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462993#issuecomment-3549481363
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But wouldn't it have not built it? It tried building the derivation, stopped half way through with no error in the nix build, and then nixpkgs-review tried getting the logs but failed (presumably because the build didn't finish).
