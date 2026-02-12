From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: include generated `constants.py` in output
Date: Thu, 12 Feb 2026 21:23:53 +0000
Message-ID: <489868.rc2801124186@nixpkgs.nixlore.dev>
In-Reply-To: <489868.patch.32fff5134988@nixpkgs.nixlore.dev>
References: <489868@nixpkgs.nixlore.dev> <489868.patch.32fff5134988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489868#discussion_r2801124186
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix

```suggestion
      # NOTE: Installing from source dir instead of $buildRoot
      # so as to omit intermediate artifacts. Installing `constants.py` from `$buildRoot` as it's generated.
```
