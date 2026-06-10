From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dusklight: 1.2.0 -> 1.3.1
Date: Wed, 10 Jun 2026 02:50:16 +0000
Message-ID: <525739.c4665993713@nixpkgs.nixlore.dev>
In-Reply-To: <525739@nixpkgs.nixlore.dev>
References: <525739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525739#issuecomment-4665993713
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to upstream the cmake files?

Hi,

Yep is upstream : https://github.com/encounter/nod/blob/v2.0.0-alpha.9/cmake/nodConfig.cmake.in

So have do this for fix issues :

```
install -Dm644 ${./nodConfig.cmake}        $out/lib/cmake/nod/nodConfig.cmake
install -Dm644 ${./nodConfigVersion.cmake} $out/lib/cmake/nod/nodConfigVersion.cmake
```

But i can fix that.

Best Regards
