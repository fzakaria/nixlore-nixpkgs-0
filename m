From: "ejalxndr" <ejalxndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 16:02:50 +0000
Message-ID: <487045.c3867462030@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3867462030
X-GitHub-Login: ejalxndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, how are the forks of luajit/luajson different?

* LuaJIT doesn't support CMake, and therefor isn't properly *fetch-able* by CMakes dependency API. The fork adds CMake support.
* LuaJSON - minor changes, but still required for Millennium to work. If the fork is not kept it will lack future features/bug fixes other platforms have.
