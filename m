From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semble: init at 0.3.3
Date: Thu, 12 Nov 2026 04:49:11 +0000
Message-ID: <530834.c6814872369@nixpkgs.nixlore.dev>
In-Reply-To: <530834@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834#issuecomment-6814872369
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know, I'm supposed to make one PR By package, but it will add a lot of delay.
>
> I'll do it if asked.

if you (or anyone reading) want to do this, i think it could be successful. model2vec looks to be the most widely used so i'd lead with that.

also if anyone's interested in offline use or targeting "exotic" platforms like musl, [this](https://git.uninsane.org/colin/nix-files/src/commit/c41b5167790808a54b3e3d29717e4c827ce02032/pkgs/by-name/semble/package.nix) and [this](https://git.uninsane.org/colin/nix-files/src/commit/c41b5167790808a54b3e3d29717e4c827ce02032/pkgs/by-name/semble-grammars/package.nix) might be useful reference. packages the recommended model via nix instead of downloading it on first run, and uses nixpkgs' tree-sitter grammars instead of semble's precompiled grammars.
