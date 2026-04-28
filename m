From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Tue, 28 Apr 2026 20:45:45 +0000
Message-ID: <509595.rc3157073472@nixpkgs.nixlore.dev>
In-Reply-To: <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3157073472
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix

```suggestion
  pathOrStr = types.coercedTo types.path toString types.str;
```
