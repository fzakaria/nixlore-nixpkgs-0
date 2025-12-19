From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphonePackages: revert to cached version
Date: Fri, 19 Dec 2025 11:42:27 +0000
Message-ID: <472359.c3674749052@nixpkgs.nixlore.dev>
In-Reply-To: <472359@nixpkgs.nixlore.dev>
References: <472359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472359#issuecomment-3674749052
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that this successfully installs `linphone-desktop` using

```shell
nix build "github:Naxdy/nixpkgs?ref=work/hotfix-linphone-build#linphonePackages.linphone-desktop"
```

on a fresh VPS.
