From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscreen: 1.3.0 -> 1.4.0
Date: Sun, 17 May 2026 18:52:18 +0000
Message-ID: <520316.rc3255303695@nixpkgs.nixlore.dev>
In-Reply-To: <520316.patch.e3f84c878698@nixpkgs.nixlore.dev>
References: <520316@nixpkgs.nixlore.dev> <520316.patch.e3f84c878698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520316#discussion_r3255303695
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix

```suggestion
        -c.electronVersion=${electron.version} \
        -c.npmRebuild=false
```

See https://github.com/siddharthvaddem/openscreen/commit/c13ec0df7dc6cb8a10a93e3288df64395d67b54d.
