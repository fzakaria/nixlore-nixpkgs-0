From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape-extensions.hexmap: use tagged release, modernize
Date: Tue, 08 Sep 2026 07:41:45 +0000
Message-ID: <561120.r5138759134@nixpkgs.nixlore.dev>
In-Reply-To: <561120@nixpkgs.nixlore.dev>
References: <561120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561120#pullrequestreview-5138759134
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.inkscape-with-extensions.override {
      inkscapeExtensions = [
        pkgs.inkscape-extensions.hexmap
      ];
    })
  ];
}
```

Reviewed-by: raboof <raboof@users.noreply.github.com>
