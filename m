From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Tue, 11 Nov 2025 19:34:58 +0000
Message-ID: <459872.r3449661070@nixpkgs.nixlore.dev>
In-Reply-To: <459872@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#pullrequestreview-3449661070
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fix `auto-patchelf` error:

```
auto-patchelf: 1 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libc.musl-x86_64.so.1 wanted by /nix/store/dh3n0kkbwr2r9ffccsmffry9vq75b6d5-rovium-0.4.0/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/@serialport/bindings-cpp/prebuilds/linux-x64/@serialport+bindings-cpp.musl.node
```

Edit: I see the comment now.  LGTM
