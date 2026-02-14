From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrra: init at 0.9.3
Date: Sat, 14 Feb 2026 19:01:46 +0000
Message-ID: <485430.rc2807804204@nixpkgs.nixlore.dev>
In-Reply-To: <485430.patch.8a69d72e6c2c@nixpkgs.nixlore.dev>
References: <485430@nixpkgs.nixlore.dev> <485430.patch.8a69d72e6c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485430#discussion_r2807804204
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix

nit: to allow overriding the ui easily, we should reference it using the bash variable that is set up by stdenv:


```suggestion
    cp -r $ui/share/pyrra/ui/* ui/build
```
