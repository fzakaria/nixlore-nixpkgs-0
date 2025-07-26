From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Sat, 26 Jul 2025 15:54:48 +0000
Message-ID: <427615.c3122088393@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3122088393
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks dramforever for sticking with me, and ensuring I don't make a total mess of things!

Latest force-push (commit hash `3b6c7f24a0b6`) _should_ include almost all change requests, and local build/tests seem to be okay :tada:

> `[root@nixos:/etc/nixos]# nixos-rebuild switch --impure --flake . && dict hello`

```
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
#> ...
Done. The new configuration is /nix/store/377vr3j69x4kbhmkgd777pabyh7l12kv-nixos-system-nixos-25.11.20250708.9807714
1 definition found

From The Collaborative International Dictionary of English v.0.53 [dict-gcide]:

  Hello \Hel*lo"\, interj. & n.
     An exclamation used as a greeting, to call attention, as an
     exclamation of surprise, or to encourage one. This variant of
     {Halloo} and {Holloo} has become the dominant form. In the
     United States, it is the most common greeting used in
     answering a telephone.
     [1913 Webster +PJC]
```
