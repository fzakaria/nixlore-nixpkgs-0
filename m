From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Sun, 04 Jan 2026 02:06:21 +0000
Message-ID: <475512.c3707531848@nixpkgs.nixlore.dev>
In-Reply-To: <475512@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#issuecomment-3707531848
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested the update script with `nix-shell maintainers/scripts/update.nix --argstr path ieda` and it works well.
> 
> But maybe we can leverage `${common-updater-scripts}/bin/update-source-version` to reduce the complexity of the update script?
> 

Thank you for your suggestion—it does work! ~~I had tried using `update-source-version` before, but it failed because I wasn’t using it correctly.~~
