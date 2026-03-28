From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stoat-desktop
Date: Sat, 28 Mar 2026 15:09:52 +0000
Message-ID: <504379.c4148235388@nixpkgs.nixlore.dev>
In-Reply-To: <504379@nixpkgs.nixlore.dev>
References: <504379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504379#issuecomment-4148235388
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override the package if you feel like tinkering.
```nix
(pkgs.stoat-desktop.override {
  electron_38 = pkgs.electron;
})
```
This isn't a proper solution though as there might be some issues with using the package since some more changes might be required to make it compatible with electron 40+. Waiting for upstream to bump the electron version is the best thing we can do right now.
