From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] crosswords: Unset `XDG_DATA_DIRS`
Date: Tue, 03 Mar 2026 13:01:41 +0000
Message-ID: <496187.rc2878144135@nixpkgs.nixlore.dev>
In-Reply-To: <496187@nixpkgs.nixlore.dev>
References: <496187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496187#discussion_r2878144135
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --unset XDG_DATA_DIRS
    )
  '';
```
