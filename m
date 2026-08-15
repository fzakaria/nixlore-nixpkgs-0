From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.12.0 -> 2.13.0
Date: Sat, 15 Aug 2026 07:00:39 +0000
Message-ID: <550209.c5301055115@nixpkgs.nixlore.dev>
In-Reply-To: <550209@nixpkgs.nixlore.dev>
References: <550209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550209#issuecomment-5301055115
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works with this sandboxProfile on darwin

```nix
  doCheck = true;
  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
    (allow network* (remote ip "*:*"))
  '';
```
