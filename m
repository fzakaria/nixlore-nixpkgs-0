From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydruid: 0.6.5 -> 0.6.8
Date: Tue, 05 Aug 2025 10:46:56 +0000
Message-ID: <431130.c3154684608@nixpkgs.nixlore.dev>
In-Reply-To: <431130@nixpkgs.nixlore.dev>
References: <431130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431130#issuecomment-3154684608
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the r-ryantm bot is failing to update the package, maybe we need to add some thing like
```
  passthru = {
    updateScript = nix-update-script { };
  };
```
