From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Wed, 29 Oct 2025 17:24:55 +0000
Message-ID: <456511.rc2474336019@nixpkgs.nixlore.dev>
In-Reply-To: <456511.rc2471398159@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.rc2471398159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2474336019
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix

When I add `pytestCheckHook` to `nativeCheckInputs` I see this error:

```
AttributeError: 'TestCase' object has no attribute 'runTest'. Did you mean: 'subTest'?
```

I have no idea how to fix this and since other pyobjc packages do not include tests, I can't look for inspiration 😢
