From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 03:15:13 +0000
Message-ID: <446207.c3336627344@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207#issuecomment-3336627344
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the ideal option if we want to do something non-trivial might be going further and trying to put clang-tools-extra in a separate package in llvmPackages.

Yeah, that would be great. But if it’s a pain I don’t want to block this if others think it’s a good idea. Maybe an incremental step would be to disable building the tools in the first place when this flag is off, since that would be desirable for a split package anyway?
