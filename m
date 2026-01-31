From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-slvs: add patch for CMake 4
Date: Sat, 31 Jan 2026 19:01:20 +0000
Message-ID: <485687.r3733275670@nixpkgs.nixlore.dev>
In-Reply-To: <485687@nixpkgs.nixlore.dev>
References: <485687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485687#pullrequestreview-3733275670
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ultimately this does

```
-        cmake_args=['-DENABLE_GUI:BOOL=OFF','-DBUILD_PYTHON:BOOL=ON'],
+        cmake_args=['-DENABLE_GUI:BOOL=OFF','-DBUILD_PYTHON:BOOL=ON', '-DCMAKE_POLICY_VERSION_MINIMUM=3.5'],
```

which looks good to me

Reviewed-by: traverseda <traverseda@users.noreply.github.com>
