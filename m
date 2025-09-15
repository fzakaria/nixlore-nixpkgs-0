From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge-rev: Not support macOS now
Date: Mon, 15 Sep 2025 11:43:16 +0000
Message-ID: <443112.c3291742581@nixpkgs.nixlore.dev>
In-Reply-To: <443112@nixpkgs.nixlore.dev>
References: <443112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443112#issuecomment-3291742581
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> I don't have a machine running macOS, can you provide the latest log in `~/Library/Application Support/io.github.clash-verge-rev.clash-verge-rev`? Also, you can join the [NixOS zh_CN matrix group](https://matrix.to/#/#zh-cn:nixos.org) and see whether other people have the same issue.

#443129 

Due to signing issues, I think it should use the prebuilt binaries instead of building from source in MacOS.  
So I add a package to download binaries in this PR.
