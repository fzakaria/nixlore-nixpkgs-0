From: "jane400" <jane400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: hide selinux xattrs
Date: Fri, 30 Oct 2026 13:22:38 +0000
Message-ID: <580953.c6523865168@nixpkgs.nixlore.dev>
In-Reply-To: <580953@nixpkgs.nixlore.dev>
References: <580953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580953#issuecomment-6523865168
X-GitHub-Login: jane400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that an alternative seems to be setting `-E no_copy_xattrs` in nixos/lib/make-ext4-fs.nix. I don't know whether that is an better solution, without knowing NixOS this seems to be overkill, I rather wanted to fix the fakeroot environment.
