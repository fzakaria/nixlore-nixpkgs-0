From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.verspec: migrate to pyproject
Date: Mon, 25 May 2026 20:18:06 +0000
Message-ID: <524160.rc3299818032@nixpkgs.nixlore.dev>
In-Reply-To: <524160.rc3299745945@nixpkgs.nixlore.dev>
References: <524160@nixpkgs.nixlore.dev> <524160.rc3299745945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524160#discussion_r3299818032
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verspec/default.nix b/pkgs/development/python-modules/verspec/default.nix

Like this ?
```nix
license = with lib.licenses; [
  bsd2 AND asl20
];
```
