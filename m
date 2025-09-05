From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 05 Sep 2025 20:40:15 +0000
Message-ID: <431820.c3259693689@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3259693689
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some folks and I were talking about the DLL situation on native Windows. While symlinking DLLs should work, some other solutions were discussed in case holes are found:

1. https://github.com/iboB/dllpatch
2. https://learn.microsoft.com/en-us/cpp/build/reference/dependentloadflag?view=msvc-160
3. Creating a custom delay load hook

Mainly because there may be some unforseen things that symlinking DLLs may present as it is not really done on Windows.
