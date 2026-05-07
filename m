From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: use installFonts
Date: Thu, 07 May 2026 19:11:57 +0000
Message-ID: <515634.rc3204076226@nixpkgs.nixlore.dev>
In-Reply-To: <515634.patch.fee5f4012e0e@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev> <515634.patch.fee5f4012e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634#discussion_r3204076226
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libertinus/package.nix b/pkgs/by-name/li/libertinus/package.nix

```suggestion

  outputs = [
    "out"
    "webfont"
  ];
```
