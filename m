From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwmenu: init at 0.3.0
Date: Sat, 27 Sep 2025 08:10:53 +0000
Message-ID: <445414.c3341388892@nixpkgs.nixlore.dev>
In-Reply-To: <445414@nixpkgs.nixlore.dev>
References: <445414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445414#issuecomment-3341388892
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bindgenHook already sets up the right environment and pulls in clang.

Oh, I didn't know that. I think in that case, we can also get rid of `llvmPackage.libclang` then.
