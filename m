From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergochat: 2.17.0 -> 2.19.1
Date: Tue, 13 Oct 2026 16:49:48 +0000
Message-ID: <553229.rc4261499926@nixpkgs.nixlore.dev>
In-Reply-To: <553229.patch.9b37ccf1038b@nixpkgs.nixlore.dev>
References: <553229@nixpkgs.nixlore.dev> <553229.patch.9b37ccf1038b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553229#discussion_r4261499926
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergochat/package.nix b/pkgs/by-name/er/ergochat/package.nix

```suggestion
    # Fix systemd reload notifications
    # https://github.com/ergochat/ergo/pull/2446
    ./0001-Fix-systemd-reload.patch
```
maybe just link to the upstream pr so it's obvious when to delete this? though i assume the patch will also just fail to apply.

edit: wow thanks for eating the context github. this was supposed to be a suggestion for `patches = [ ... ];`
