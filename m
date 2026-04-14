From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Tue, 14 Apr 2026 12:52:55 +0000
Message-ID: <482818.c4244017519@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-4244017519
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> testers.hasCmakeConfigModules check if we can import hdf5-config.cmake, we should pass that check for downstream to use the cmake configure file

I am struggling with the broken CMake module. `testers.hasCmakeConfigModules` is not very helpful, since it just states that I cannot find the module file when the file itself is clearly present.
I currently have limited time to work on it. If anyone has an idea how to fix it, please let me know.
