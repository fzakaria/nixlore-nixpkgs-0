From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain-core: 1.1.3 -> 1.2.2; python3Packages.langchain: disable flaky test
Date: Wed, 17 Dec 2025 23:11:46 +0000
Message-ID: <471724.c3667546100@nixpkgs.nixlore.dev>
In-Reply-To: <471724@nixpkgs.nixlore.dev>
References: <471724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471724#issuecomment-3667546100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I plan to look at `executorch` soon and determine why CMake isn't building it for Darwin (and, hopefully, this will get us to aarch64-linux)

I'm not sure it is supposed to work on Darwin, but I am not entirely sure.
The effort to fix it on `aarch64-linux` happens in https://github.com/NixOS/nixpkgs/pull/470119, but is not complete yet. Feel free to chime in :)
