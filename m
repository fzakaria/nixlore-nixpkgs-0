From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Mon, 09 Mar 2026 21:44:49 +0000
Message-ID: <496885.rc2908100287@nixpkgs.nixlore.dev>
In-Reply-To: <496885.patch.977753c5f1e0@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.patch.977753c5f1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2908100287
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix

I think to fix the potential white space issue you should simply:


```suggestion
                curl -X DELETE "${s.baseAddress}/$id"
```
