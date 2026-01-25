From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] electron_40: init at 40.0.0
Date: Sun, 25 Jan 2026 11:26:28 +0000
Message-ID: <483081.c3796468153@nixpkgs.nixlore.dev>
In-Reply-To: <483081@nixpkgs.nixlore.dev>
References: <483081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483081#issuecomment-3796468153
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty crazy that ofborg can *almost* build electron

```
[43019/44734] CXX obj/extensions/browser/browser_sources/sandboxed_unpacker.o
[43020/44734] CXX obj/extensions/browser/browser_sources/extension_protocols.o
[43021/44734] CXX obj/extensions/browser/browser_sources/state_store_test_observer.o
[43022/44734] CXX obj/extensions/browser/browser_sources/state_store.o
[43023/44734] CXX obj/extensions/browser/browser_sources/supervised_user_extensions_delegate.o
error: building of '/nix/store/wz8kvhixila8ky5swway2j6bakvqzsir-electron-unwrapped-40.0.0.drv' from in-memory derivation timed out after 18000 seconds
```

I believe the rest of the build would have gone fine as well.
I'll merge this soon.
