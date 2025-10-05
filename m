From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 14:04:52 +0000
Message-ID: <448839.c3369081421@nixpkgs.nixlore.dev>
In-Reply-To: <448839@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#issuecomment-3369081421
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be something weird about paths:
```
test-format-PlistGenerate> -    <string>/nix/store/vvfl2cmkd15w0nwj6n7d7zarg1gq98c8-testfile</string>
test-format-PlistGenerate> +    <string>/path/to/nixpkgs/pkgs/pkgs-lib/tests/testfile</string>
```
