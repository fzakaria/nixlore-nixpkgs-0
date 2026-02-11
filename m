From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 09:08:16 +0000
Message-ID: <486609.rc2792147053@nixpkgs.nixlore.dev>
In-Reply-To: <486609.rc2791836413@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev> <486609.rc2791836413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#discussion_r2792147053
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix

Heres a patch to keep it lowercase: https://github.com/sarcasticadmin/nixpkgs/commit/5dcb65d3d2852bfa4d05c1673f8be7fea3ce33ab I would like to incorporate it before we merge.

I confirmed `js8call` builds and launches correctly with this too:

```
nix build .#js8call
nix shell .#js8call
gio launch  ./result/share/applications/JS8Call.desktop
```
