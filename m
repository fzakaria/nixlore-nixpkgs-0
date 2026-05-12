From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: expose extra package binaries via PATH
Date: Tue, 12 May 2026 03:44:57 +0000
Message-ID: <519232.c4427149750@nixpkgs.nixlore.dev>
In-Reply-To: <519232@nixpkgs.nixlore.dev>
References: <519232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519232#issuecomment-4427149750
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some searching on GitHub beforehand, but I couldn't find any pull requests that were doing almost the same thing.
I apologize if I've created a duplicate pull request.
My code is somewhat defensive, doing nothing if there's nothing to report, and the path separator is an Emacs Lisp variable, which reduces OS dependency. However, honestly, considering the range of Nix's supported platforms, that difference might not matter.
