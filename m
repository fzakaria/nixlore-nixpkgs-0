From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 12 Aug 2025 15:42:54 +0000
Message-ID: <431820.c3179919325@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3179919325
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought stub libraries, like .lib or .dll.a, were optional?

They are not required in reality, but it is "tradition" I guess you could say that they are required.

They are not required with MinGW, and for LLVM-based toolchains it requires the frontend to put in some effort. In rustc this is called "raw-dylib". I'm unsure if Clang has this feature.
