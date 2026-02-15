From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jaero: init at 1.0.4.14-unstable-2023-11-21
Date: Sun, 15 Feb 2026 21:54:04 +0000
Message-ID: <460681.c3905252271@nixpkgs.nixlore.dev>
In-Reply-To: <460681@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681#issuecomment-3905252271
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should either fix it for `x86_64-darwin` or marking as unsupported for that platform 
```
       >
       >
       >
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:2 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/c8xjxh25yd4vbfw10sy37d4p6xlbcrjh-libcorrect-0-unstable-2018-10-10.drv'.
```
