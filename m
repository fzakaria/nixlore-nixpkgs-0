From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldfish: init at 18.11.51
Date: Fri, 13 Nov 2026 10:24:34 +0000
Message-ID: <576213.rc4562159389@nixpkgs.nixlore.dev>
In-Reply-To: <576213.patch.f1c47895e42f@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev> <576213.patch.f1c47895e42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213#discussion_r4562159389
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix

```
    export HOME=$(mktemp -d)
    xmake global --network=private
```

It should be possible to enable offline compilation for xmake, sometimes it is necessary to modify the project code and add the option 'system=true', [with a reference (which may be outdated)](https://github.com/wineee/nur-packages/blob/8542d4c9473198ddca8e2b1a8d6f40528a170b84/pkgs/mogan/use-system-lib.patch)
