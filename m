From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-webkit: apply CMake 4 compat patch to overriden libjxl
Date: Thu, 02 Oct 2025 00:06:52 +0000
Message-ID: <447855.c3358567472@nixpkgs.nixlore.dev>
In-Reply-To: <447855@nixpkgs.nixlore.dev>
References: <447855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447855#issuecomment-3358567472
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet the nixpkgs-vet check failed oddly. `./ci/nixpkgs-vet.sh staging-next https://github.com/NixOS/nixpkgs.git` passes on my machine.

```
error: SQLite database '/build/tmp.QHFPBbdmin/db/db.sqlite' is busy
- Nix evaluation failed for some package in `pkgs/by-name`, see error above
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
error: Cannot build '/nix/store/llfyzqmgn41jsgnp95vh5kx085f1nw7a-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qq610051nzig5hfa72sjsrmjzrk6bdxa-nixpkgs-vet
```
