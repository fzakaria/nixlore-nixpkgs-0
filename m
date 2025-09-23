From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Tue, 23 Sep 2025 07:15:21 +0000
Message-ID: <444745.c3322721717@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#issuecomment-3322721717
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the hash update issue got fixed in `nix-update`, and the bump is in master now. There's still maybe ~ 3 actual fixes here to make `update.nix` not fail prematurely, and afew derivations where the custom update script provides a fuller update (pull new `package.json`, generate new vendored `package-lock.json`, calculate `npmDepsHash` based on that).

Too busy with uni rn to do any Nix stuff, will get back to this when I have more time.
