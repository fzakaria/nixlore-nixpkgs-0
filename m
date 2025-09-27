From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rimsort: fix desktop items, 1.0.30 -> 1.0.39, add auto update script
Date: Sat, 27 Sep 2025 15:52:12 +0000
Message-ID: <435600.c3341875665@nixpkgs.nixlore.dev>
In-Reply-To: <435600@nixpkgs.nixlore.dev>
References: <435600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435600#issuecomment-3341875665
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you update to the latest version again? A lot of changes in the newer releases of Rimsort. Would be good to know all still works. Also, `steam-run.patch` stopped applying successfully in the newer versions:
```
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > applying patch /nix/store/jc42h9gp1rc9gb4ywyz4wsjmk8h3sp5s-todds-path.patch
       > patching file app/utils/todds/wrapper.py
       > Hunk #1 succeeded at 95 with fuzz 1 (offset 29 lines).
       > applying patch /nix/store/nlkr6l4zlqfw0m4f61f1vcbv6qhvda6j-steam-run.patch
       > patching file app/utils/generic.py
       > Hunk #1 FAILED at 255.
       > 1 out of 1 hunk FAILED -- saving rejects to file app/utils/generic.py.rej
       > patching file app/utils/steam/steamcmd/wrapper.py
       > Hunk #1 succeeded at 317 (offset 1 line).
```

Finally, a new package `python3Packages.zstandard` in needed in `buildInputs`.
