From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:47:59 +0000
Message-ID: <456521.r4963190946@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#pullrequestreview-4963190946
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, great to see this. I look forward to trying it

Currently CI is failing due to the manual adjustments:
```
 error: Cannot build '/nix/store/fb9n5wprzfs6wi250s08v242rc5wyglp-nixos-manual-html.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/y1scwmg6bi4hrqnn6p5n7jwfwpp4nrgd-nixos-manual-html
       Last 25 log lines:
       >     - module-services-pterodactyl-basic-usage
       >
       > This can happen when an identifier was added, renamed, or removed.
       >
       >     Added new content?
       >         $ redirects add-content <identifier> <path>
       >     often:
       >         $ redirects add-content <identifier> index.html
       >
       >     Moved existing content to a different output path?
       >         $ redirects move-content <identifier> <path>
       >
       >     Renamed existing identifiers?
       >         $ redirects rename-identifier <old-identifier> <new-identifier>
       >
       >     Removed content? Redirect to alternatives or relevant release notes.
       >         $ redirects remove-and-redirect <identifier> <target-identifier>
       >
       >     NOTE: Run the right nix-shell to make this command available.
       >         Nixpkgs:
       >         $ nix-shell doc
       >         NixOS:
       >         $ nix-shell nixos/doc/manual
       >
       > NOTE: If your build passes locally and you see this message in CI, you probably need a rebase.

```
And some other changes raised
