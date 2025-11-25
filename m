From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssc: enable strictDeps
Date: Tue, 25 Nov 2025 20:26:20 +0000
Message-ID: <465017.c3577454378@nixpkgs.nixlore.dev>
In-Reply-To: <465017@nixpkgs.nixlore.dev>
References: <465017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465017#issuecomment-3577454378
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nom-build -A pkgsCross.aarch64-multiplatform.libssc` fails with 
```
libssc> Program protoc-c protoc-c found: NO
libssc> 
libssc> meson.build:75:15: ERROR: Program 'protoc-c protoc-c' not found or not executable
```
for me
