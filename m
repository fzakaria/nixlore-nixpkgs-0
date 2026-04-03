From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 6.6.2 -> 6.7.5, _64gram: 1.1.94 -> 1.1.99
Date: Fri, 03 Apr 2026 01:07:12 +0000
Message-ID: <505783.c4181252070@nixpkgs.nixlore.dev>
In-Reply-To: <505783@nixpkgs.nixlore.dev>
References: <505783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505783#issuecomment-4181252070
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin failure due to missing swift:
> 
> ```
>         > CMake Error at Telegram/lib_translate/CMakeLists.txt:8 (enable_language):
>        >   No CMAKE_Swift_COMPILER could be found.
>        >
>        >   Tell CMake where to find the compiler by setting either the environment
>        >   variable "SWIFTC" or the CMake cache entry CMAKE_Swift_COMPILER to the full
>        >   path to the compiler, or to the compiler name if it is in the PATH.
> ```

This requires swift 6, unfortunately....
