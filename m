From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: 1.4.0 -> 2.0.0
Date: Sun, 08 Feb 2026 16:58:13 +0000
Message-ID: <487772.rc2779514870@nixpkgs.nixlore.dev>
In-Reply-To: <487772.patch.83343bc8bb08@nixpkgs.nixlore.dev>
References: <487772@nixpkgs.nixlore.dev> <487772.patch.83343bc8bb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487772#discussion_r2779514870
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gittyup/package.nix b/pkgs/by-name/gi/gittyup/package.nix

```suggestion
    # Those are not program libs, just some Qt libs that the build system leaks for some reason
```

Just a nit: it's not Qt5 anymore.
