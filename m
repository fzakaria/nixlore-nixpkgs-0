From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Tue, 19 Aug 2025 14:15:53 +0000
Message-ID: <434360.c3200956875@nixpkgs.nixlore.dev>
In-Reply-To: <434360@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#issuecomment-3200956875
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master, changed `radicle-tui` to use `fetchFromRadicle`, and simplified its update script.

I checked all FODs again using `nix build -f. radicle-node.src radicle-httpd.src radicle-explorer.src radicle-tui.src --rebuild` and tested `radicle-tui`'s update script again.

Are there any blockers remaining?
