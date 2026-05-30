From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Sat, 30 May 2026 03:35:38 +0000
Message-ID: <506992.rc3327964687@nixpkgs.nixlore.dev>
In-Reply-To: <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev> <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#discussion_r3327964687
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightcore/package.nix b/pkgs/by-name/fl/flightcore/package.nix

Any reason this can't use a symlink? Those are usually faster than copying.


```suggestion
    ln -s "${finalAttrs.frontend}"/dist src-vue
```
