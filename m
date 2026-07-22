From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Wed, 22 Jul 2026 10:05:51 +0000
Message-ID: <440688.rc3629334904@nixpkgs.nixlore.dev>
In-Reply-To: <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev> <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#discussion_r3629334904
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorize-pinyin/default.nix b/pkgs/development/python-modules/colorize-pinyin/default.nix

```suggestion

  nativeCheckInputs = [
    unittestCheckHook
  ];

```
The package has tests we should run
