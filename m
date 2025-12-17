From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Wed, 17 Dec 2025 22:52:12 +0000
Message-ID: <471058.c3667504412@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3667504412
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More clues?

<https://github.com/mpv-player/mpv/blob/122abdfec3124bfc92a2918a70ca8150eee68338/TOOLS/osxbundle.py#L95>
```
mpv> Creating macOS application bundle (version: 0.40.0)...
mpv> > copying bundle skeleton
mpv> > copying binary
mpv> > generating Info.plist
mpv> > signing bundle with ad-hoc pseudo identity
mpv> libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
mpv> libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
mpv> libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
mpv> done.
```
