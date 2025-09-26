From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 26 Sep 2025 05:52:42 +0000
Message-ID: <446197.c3336869796@nixpkgs.nixlore.dev>
In-Reply-To: <446197@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#issuecomment-3336869796
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out the PR and got:

```
$ nom-build -A syncthing.tests
[...]
       error: attribute 'gui' missing
       at /home/bf/nixpkgs/nixos/modules/services/networking/syncthing.nix:856:22:
          855|       {
          856|         assertion = (cfg.settings.gui ? password) -> cfg.guiPasswordFile == null;
             |                      ^
          857|         message = ''
```
