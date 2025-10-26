From: "DocBrown101" <DocBrown101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: 2025.34 -> 2025.38
Date: Sun, 26 Oct 2025 09:54:46 +0000
Message-ID: <445417.c3448301032@nixpkgs.nixlore.dev>
In-Reply-To: <445417@nixpkgs.nixlore.dev>
References: <445417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445417#issuecomment-3448301032
X-GitHub-Login: DocBrown101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wegank @Mic92, would it be possible to use a category for the link? Either “Development” or “Utility.”

```nix
  desktopItems = [
    (makeDesktopItem {
      name = "SourceGit";
      exec = "SourceGit";
      icon = "SourceGit";
      categories = ["Development"];
      desktopName = "SourceGit";
      terminal = false;
      comment = finalAttrs.meta.description;
    })
  ];
```
