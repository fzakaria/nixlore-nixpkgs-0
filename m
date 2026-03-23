From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.10.0 -> 2.11.0
Date: Mon, 23 Mar 2026 22:11:05 +0000
Message-ID: <502810.c4114043186@nixpkgs.nixlore.dev>
In-Reply-To: <502810@nixpkgs.nixlore.dev>
References: <502810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502810#issuecomment-4114043186
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm is falling over with:

```
       > CMake Error at third_party/gloo/cmake/Hipify.cmake:25 (message):
       >   Failed to get hipify files list!
       > Call Stack (most recent call first):
       >   third_party/gloo/cmake/Dependencies.cmake:142 (include)
       >   third_party/gloo/CMakeLists.txt:112 (include)
```

I expect to have time to investigate tonight.
