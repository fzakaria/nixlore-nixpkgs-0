From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Sat, 20 Jun 2026 17:09:53 +0000
Message-ID: <517626.rc3447077083@nixpkgs.nixlore.dev>
In-Reply-To: <517626.patch.a88f61cda9c8@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.patch.a88f61cda9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3447077083
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix

```suggestion
  dontFixup = true;
  dontStrip = true;
```

IMHO fixup is a broader guard than just stip. 🤔
