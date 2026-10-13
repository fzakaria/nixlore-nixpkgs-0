From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 13 Oct 2026 13:02:58 +0000
Message-ID: <535319.c6146167921@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-6146167921
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
error: Cannot build '/nix/store/5562yvhw5dyljl0lpfndjd5ilrc0mnvx-nixos-manual-html.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/pc4np4j99q6cxm2zyciyfqcplw7jry0a-nixos-manual-html
       Last 25 log lines:
       >     - sec-crowdsec-reset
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
After adding `documentation.nixos.enable = false;` to my config it builds correctly. The errors seems to be disappeared too.
