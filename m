From: "ngysling" <ngysling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] discord-rich-presence-plex: init at v2.15.0
Date: Fri, 05 Sep 2025 15:51:28 +0000
Message-ID: <440453.c3258855081@nixpkgs.nixlore.dev>
In-Reply-To: <440453@nixpkgs.nixlore.dev>
References: <440453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440453#issuecomment-3258855081
X-GitHub-Login: ngysling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having trouble using nixfmt. I'm following the instructions in the failing test
nix-shell --run treefmt gives me a SomeThingsFailToEvaluate error:
`        > traversed 48920 files
       > emitted 44124 files for processing
       > formatted 43100 files (1 changed) in 1m3.174s
       > Error: failed to finalise formatting: formatting failures detected
       For full logs, run:
         nix log /nix/store/3x3radcqhyinyhg1w58fgfbm5wjiykjq-treefmt-check.drv
Some files are not properly formatted
Please format them by going to the Nixpkgs root directory and running one of:
  nix-shell --run treefmt
  nix develop --command treefmt
  nix fmt
Make sure your branch is up to date with master; rebase if not.
If you're having trouble, please ping @NixOS/nix-formatting`

@NixOS/nix-formatting
