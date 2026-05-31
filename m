From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtWrapperArgs is broken with __structuredAttrs = true
Date: Sun, 31 May 2026 09:49:59 +0000
Message-ID: <526275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526275
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329977447

Error log:
```
<stdin>: In function 'main':
<stdin>:61:6: error: #error makeCWrapper: Unknown argument /nix/store/ip1kxiyrb3zhv27fwlmqbixb9bfkpdx4-qtbase-6.11.0-only-plugins-qml/lib/qt-6/plugins
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526275
