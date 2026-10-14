From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: fix running with syntax-highlighting
Date: Wed, 14 Oct 2026 21:30:51 +0000
Message-ID: <569134.rc4276486067@nixpkgs.nixlore.dev>
In-Reply-To: <569134.patch.96c4fa13311a@nixpkgs.nixlore.dev>
References: <569134@nixpkgs.nixlore.dev> <569134.patch.96c4fa13311a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569134#discussion_r4276486067
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix

I'm fine with the condition, but do see Sandro's bitrot argument. How about

```suggestion
  version = "1.10.18"; # please check if ./pandoc-3.7.patch can be dropped
```
