From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: init at 0.7.0
Date: Sun, 09 Nov 2025 16:31:40 +0000
Message-ID: <460074.c3508502569@nixpkgs.nixlore.dev>
In-Reply-To: <460074@nixpkgs.nixlore.dev>
References: <460074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460074#issuecomment-3508502569
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460074`
Commit: [`717bf275da4eee90833c186e4aa6bbce6d93ae3b`](https://github.com/NixOS/nixpkgs/commit/717bf275da4eee90833c186e4aa6bbce6d93ae3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/717bf275da4eee90833c186e4aa6bbce6d93ae3b..pull/460074/head))
Merge: [`b47b352480e3df5377738f35612b18ee250dbe5b`](https://github.com/NixOS/nixpkgs/commit/b47b352480e3df5377738f35612b18ee250dbe5b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19211133510

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460074-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xjasblg63f46ynll609jpyk89nx8j04m-resterm-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460074-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/34d78qlqw4ddqy6v15y03msj8inb5mas-resterm-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resterm

---

Error logs: `x86_64-darwin`

resterm
<pre>testing.tRunner.func1()
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1875 +0x35b
panic({0x4031000?, 0xc0001205b0?})
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x4168840, 0xc00013e240})
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/unkn0wn-root/resterm/internal/httpclient.startEchoWebSocketServer(0xc000103180)
	/nix/build/nix-9943-823106931/source/internal/httpclient/stream_ws_test.go:31 +0x87
github.com/unkn0wn-root/resterm/internal/httpclient.TestExecuteWebSocketChat(0xc000103180)
	/nix/build/nix-9943-823106931/source/internal/httpclient/stream_ws_test.go:65 +0x3b
testing.tRunner(0xc000103180, 0x4161458)
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/unkn0wn-root/resterm/internal/httpclient	1.485s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resterm

---

Error logs: `aarch64-darwin`

resterm
<pre>testing.tRunner.func1()
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1875 +0x31c
panic({0x102a91ec0?, 0x14000202080?})
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102bc9480, 0x1400020c060})
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/unkn0wn-root/resterm/internal/httpclient.startEchoWebSocketServer(0x14000218000)
	/nix/build/nix-8327-3804928383/source/internal/httpclient/stream_ws_test.go:31 +0x88
github.com/unkn0wn-root/resterm/internal/httpclient.TestExecuteWebSocketChat(0x14000218000)
	/nix/build/nix-8327-3804928383/source/internal/httpclient/stream_ws_test.go:65 +0x34
testing.tRunner(0x14000218000, 0x102bc20b8)
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/unkn0wn-root/resterm/internal/httpclient	0.543s
FAIL</pre>
