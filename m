From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Tue, 30 Sep 2025 17:24:43 +0000
Message-ID: <447520.c3353151679@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3353151679
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
PS> tar -x -f nixos-system-x86_64-cygwin.tar
PS> .\cygwin.cmd
```

Anyone have any thoughts on automating the install process?  We could quite easily drop an install.cmd/ps1 next to the tarball, and continue to depend on the bsdtar that's included with (some versions?) of windows.  We might want to enable case sensitive files before unpacking the tar, so having a script would be nice.

However, I don't really like the idea of the installer being two separate loose files.  Perhaps there's a good way to embed the tarball in a cmd/ps1 script?  Perhaps we could make an installer with mingw?
