From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakapi: 2.15.0 -> 2.16.0
Date: Thu, 16 Oct 2025 13:18:25 +0000
Message-ID: <452555.c3410858231@nixpkgs.nixlore.dev>
In-Reply-To: <452555@nixpkgs.nixlore.dev>
References: <452555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452555#issuecomment-3410858231
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452555`
Commit: `7bb62885a1627d09d240fa24ca03a2a40cfa41d8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wakapi

---

Error logs: `x86_64-linux`

wakapi
<pre>                   /build/source/vendor/github.com/stretchr/testify/suite/suite.go:89 +0x37
            github.com/stretchr/testify/suite.Run.func1.1()
                /build/source/vendor/github.com/stretchr/testify/suite/suite.go:184 +0x25f
            panic({0x10eb5e0?, 0xc00003d938?})
                /nix/store/f01qkydd3c2jqwi4w6hkddkf3blp16kw-go-1.25.1/share/go/src/runtime/panic.go:783 +0x132
            github.com/muety/wakapi/routes.(*LoginHandlerTestSuite).TestPostSignup_Success(0xc000552000)
                /build/source/routes/login_test.go:214 +0xa2f
            reflect.Value.call({0xc000035600?, 0xc000096c20?, 0x4?}, {0x11516c1, 0x4}, {0xc00495ff28, 0x1, 0x40?})
                /nix/store/f01qkydd3c2jqwi4w6hkddkf3blp16kw-go-1.25.1/share/go/src/reflect/value.go:581 +0xcc6
            reflect.Value.Call({0xc000035600?, 0xc000096c20?, 0x1908c48?}, {0xc00495ff28?, 0x10cee80?, 0x1?})
                /nix/store/f01qkydd3c2jqwi4w6hkddkf3blp16kw-go-1.25.1/share/go/src/reflect/value.go:365 +0xb9
            github.com/stretchr/testify/suite.Run.func1(0xc00057bdc0)
                /build/source/vendor/github.com/stretchr/testify/suite/suite.go:196 +0x425
            testing.tRunner(0xc00057bdc0, 0xc0005037a0)
                /nix/store/f01qkydd3c2jqwi4w6hkddkf3blp16kw-go-1.25.1/share/go/src/testing/testing.go:1934 +0xea
            created by testing.(*T).Run in goroutine 33
                /nix/store/f01qkydd3c2jqwi4w6hkddkf3blp16kw-go-1.25.1/share/go/src/testing/testing.go:1997 +0x465
FAIL
FAIL    github.com/muety/wakapi/routes  0.150s
FAIL</pre>
