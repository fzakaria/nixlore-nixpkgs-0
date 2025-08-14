From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages.tables: init at 0.9.5
Date: Thu, 14 Aug 2025 21:24:47 +0000
Message-ID: <433287.c3189912443@nixpkgs.nixlore.dev>
In-Reply-To: <433287@nixpkgs.nixlore.dev>
References: <433287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433287#issuecomment-3189912443
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fsagbuya how do you build/test it ? 

```
[nix-shell:~/.cache/nixpkgs-review/pr-433287/nixpkgs]$ nix-build -A nextcloud30Packages.packages.tables
error: the expression selected by the selection path 'nextcloud30Packages.packages.tables' should be a set but is a function
```
