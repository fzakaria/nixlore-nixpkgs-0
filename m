From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape-extensions.textext: 1.12.0 -> 1.13.0
Date: Sat, 14 Feb 2026 11:03:57 +0000
Message-ID: <478715.r3801560197@nixpkgs.nixlore.dev>
In-Reply-To: <478715@nixpkgs.nixlore.dev>
References: <478715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478715#pullrequestreview-3801560197
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with:
```
pkgs.mkShell {
  buildInputs = [
    (pkgs.inkscape-with-extensions.override {
      inkscapeExtensions = [
        pkgs.inkscape-extensions.textext
        #textext
      ];
    })
  ];
}
```
seems to work

Reviewed-by: raboof <raboof@users.noreply.github.com>
