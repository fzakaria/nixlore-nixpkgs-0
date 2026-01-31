From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _2ship2harkinian: 3.0.2 -> 4.0.0
Date: Sat, 31 Jan 2026 12:45:58 +0000
Message-ID: <485510.rc2749527681@nixpkgs.nixlore.dev>
In-Reply-To: <485510.patch.6ca6a4210f27@nixpkgs.nixlore.dev>
References: <485510@nixpkgs.nixlore.dev> <485510.patch.6ca6a4210f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485510#discussion_r2749527681
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix

Please add
```suggestion
__structuredAttrs = true;
enableParallelBuilding = true;
```

I verified that it works in #483445
