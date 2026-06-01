From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Mon, 01 Jun 2026 05:29:20 +0000
Message-ID: <515775.c4589809941@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#issuecomment-4589809941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked deeper, and the problem is in the `bext` "source-dependency":
```
du -hs /nix/store/0q81diwx9i5y99pjhjfr09q96y15a0wn-source
5.2G    /nix/store/0q81diwx9i5y99pjhjfr09q96y15a0wn-source
```
