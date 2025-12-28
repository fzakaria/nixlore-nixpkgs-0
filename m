From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gparted: add full variant
Date: Sun, 28 Dec 2025 15:04:01 +0000
Message-ID: <474460.c3694810634@nixpkgs.nixlore.dev>
In-Reply-To: <474460@nixpkgs.nixlore.dev>
References: <474460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474460#issuecomment-3694810634
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It grew from 348M to 508M.

```
=> nix path-info -hS /nix/store/m3qv22d257445i3ycih6miggbpjb8hxw-gparted-1.7.0
/nix/store/m3qv22d257445i3ycih6miggbpjb8hxw-gparted-1.7.0        348.0 MiB
```

```
=> nix path-info -hS ./results/gparted-x86_64-linux
/nix/store/0c2phq6fksjb9wprjbik96cwbrdhh8ml-gparted-1.7.0        508.1 MiB
```
