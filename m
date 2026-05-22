From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Make llvm_21, etc honor llvmPackages overrides
Date: Fri, 22 May 2026 16:01:19 +0000
Message-ID: <515346.r4346941405@nixpkgs.nixlore.dev>
In-Reply-To: <515346@nixpkgs.nixlore.dev>
References: <515346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515346#pullrequestreview-4346941405
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda have been wanting us to drop `clang_X`, `lld_X`, `lldb_X`, and `llvm_X` and put them into aliases because of the exact problem this PR aims to solve. Been thinking about it for like a year but haven't done much on it. Probably worth discussing.
