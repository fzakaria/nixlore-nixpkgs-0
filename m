From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.eigenpy: 3.13.0 -> 3.14.0 + clean, jrl-cmakemodules: fix, python3Packages.coal: add python3Packages.eigenpy.withCholmod support
Date: Sun, 06 Dec 2026 20:24:57 +0000
Message-ID: <597560.c7464308004@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560#issuecomment-7464308004
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build on my darwin machine:

```
> CMake Error at CMakeLists.txt:161 (message):
>   Your version of Eigen is too low.  Should be at least 3.4.90.  Current
>   version is 3.4.1.
```
