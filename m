From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 31 Oct 2026 15:33:29 +0000
Message-ID: <580697.c6545454494@nixpkgs.nixlore.dev>
In-Reply-To: <580697@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#issuecomment-6545454494
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simplified

```nix
stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isAarch64
```

to

```nix
stdenvNoCC.hostPlatform.system == "aarch64-darwin"
```
