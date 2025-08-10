From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: propagate `libxml2`
Date: Sun, 10 Aug 2025 08:34:28 +0000
Message-ID: <431240.c3172470057@nixpkgs.nixlore.dev>
In-Reply-To: <431240@nixpkgs.nixlore.dev>
References: <431240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431240#issuecomment-3172470057
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That or `llvm-config(1)`, yes. Or rather I think they switched from passing an absolute path to using `-lxml2` or something. Not totally sure. I saw a recent LLVM commit that looked relevant but I can’t immediately find it again.
