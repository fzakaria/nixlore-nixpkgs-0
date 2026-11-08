From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vencord: remove stray patch
Date: Sun, 08 Nov 2026 16:47:53 +0000
Message-ID: <584986.r5818719821@nixpkgs.nixlore.dev>
In-Reply-To: <584986@nixpkgs.nixlore.dev>
References: <584986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584986#pullrequestreview-5818719821
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what i can tell is the CI correct and the patch is still in use in the release-26.05 branch

```
$ rg "fix-deps.patch"
pkgs/by-name/ve/vencord/package.nix
34:  patches = [ ./fix-deps.patch ];
```
