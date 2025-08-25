From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: 0.14.0 -> 0.15.0
Date: Mon, 25 Aug 2025 13:44:13 +0000
Message-ID: <436560.c3220345591@nixpkgs.nixlore.dev>
In-Reply-To: <436560@nixpkgs.nixlore.dev>
References: <436560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436560#issuecomment-3220345591
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry, my question was if zls ( built with `zig_0_15`) works with project that is built with `pkgs.zig` ( `pkgs.zig_0_14` )

my bad for misunderstanding.
I just tried and can confirm that it doesn't work (as @0x5a4 already said):
```
LSP[zls][Warning] ZLS '0.15.0' does not support Zig '0.14.1'. A ZLS '0.14' release s
hould be used instead.
```

Instead of updating, should I add another it as another package `zls_0_15`? Or update and add `zls_0_14`?
Or do we just wait a bit, for #435835 to be merged and for projects to catch up?
