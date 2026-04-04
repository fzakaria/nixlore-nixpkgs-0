From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiredtiger: 3.2.1 -> 11.3.1
Date: Sat, 04 Apr 2026 10:42:45 +0000
Message-ID: <438117.rc3035445977@nixpkgs.nixlore.dev>
In-Reply-To: <438117.patch.67f6cbc0c06b@nixpkgs.nixlore.dev>
References: <438117@nixpkgs.nixlore.dev> <438117.patch.67f6cbc0c06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438117#discussion_r3035445977
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix

```suggestion
  env.NIX_CFLAGS_COMPILE = "-Wno-array-bounds";
```

Environment variables must be strings, booleans or integers. Did nobody try to eval this before merge? 😅
