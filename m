From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.lua: 0.10.26 -> 0.10.28
Date: Thu, 23 Oct 2025 16:59:55 +0000
Message-ID: <454960.c3438113645@nixpkgs.nixlore.dev>
In-Reply-To: <454960@nixpkgs.nixlore.dev>
References: <454960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454960#issuecomment-3438113645
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`emiluaPlugins.tdlib` fails to build not because of this PR but due to an incompatibility with CMake >= 4.0. [^1][^2]

[^1]:https://gitlab.com/emilua/tdlib/-/blob/v1.0.4/CMakeLists.txt#L1
[^2]:https://cmake.org/cmake/help/v4.1/command/cmake_minimum_required.html
