From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Fri, 30 Jan 2026 22:37:29 +0000
Message-ID: <482926.rc2748254327@nixpkgs.nixlore.dev>
In-Reply-To: <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev> <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#discussion_r2748254327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpiodevice/default.nix b/pkgs/development/python-modules/gpiodevice/default.nix

```suggestion
    homepage = "https://github.com/pimoroni/gpiodevice-python";
    changelog = "https://github.com/pimoroni/gpiodevice-python/releases/tag/${finalAttrs.src.tag}";
```
