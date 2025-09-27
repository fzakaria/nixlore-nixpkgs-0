From: "wra-bradshaw" <wra-bradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container: won't start
Date: Sat, 27 Sep 2025 09:42:52 +0000
Message-ID: <445648.c3341453906@nixpkgs.nixlore.dev>
In-Reply-To: <445648@nixpkgs.nixlore.dev>
References: <445648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445648#issuecomment-3341453906
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`container system logs -f` shows
```
2025-09-27 19:42:42.756316+1000 0xbe4f3    Info        0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] starting container-apiserver
2025-09-27 19:42:42.756991+1000 0xbe4f3    Info        0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] configuring XPC server
2025-09-27 19:42:42.757052+1000 0xbe4f3    Info        0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] initializing plugin loader [installRoot=/etc/profiles/per-user/will/]
2025-09-27 19:42:42.757251+1000 0xbe4f3    Info        0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] detecting user plugins directory [path=/etc/profiles/per-user/will/libexec/container-plugins]
2025-09-27 19:42:42.757436+1000 0xbe4f3    Info        0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] discovered plugin directory [path=/nix/store/a66zwa3iyb374pa8p12s148wi8pwnph2-container-0.4.1/bin/plugins]
2025-09-27 19:42:42.757458+1000 0xbe4f3    Info        0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] discovered plugin directory [path=/etc/profiles/per-user/will/libexec/container/plugins]
2025-09-27 19:42:42.759881+1000 0xbe4f3    Error       0x0                  52612  0    container-apiserver: [com.apple.container:APIServer] container-apiserver failed [error=internalError: "cannot find network plugin"]
```
