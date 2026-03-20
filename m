From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: fix qt wrapping
Date: Fri, 20 Mar 2026 10:59:56 +0000
Message-ID: <499937.c4097249707@nixpkgs.nixlore.dev>
In-Reply-To: <499937@nixpkgs.nixlore.dev>
References: <499937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499937#issuecomment-4097249707
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What issues does this cause?

I have:
``` nix
  nativeBuildInputs = [
    cmake
    gobject-introspection
    qt6.qttools
    qt6.wrapQtAppsHook
    makeWrapper
  ];
```

Doesn't this add the QtAppHook anyway?
