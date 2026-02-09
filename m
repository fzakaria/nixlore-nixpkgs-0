From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: split man & info outputs
Date: Mon, 09 Feb 2026 08:43:22 +0000
Message-ID: <488315.c3870183501@nixpkgs.nixlore.dev>
In-Reply-To: <488315@nixpkgs.nixlore.dev>
References: <488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488315#issuecomment-3870183501
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. I don't understand why the hardened profile would make the tests fail with multiple outputs though.

I mostly have problems with tests for other packages (git, libvirt, pythonPackages.anyio, pythonPackages.pyfakefs, pythonPackages.asyncssh, pythonPackages.dulwich, pythonPackages.urwid). I have to disable tests, which leads to a massive rebuild.

> I'm getting this build failure on master now, not using hardened profile either. #488504 ?

I checked it on the latest branch nixpkgs on a virtual machine - the build is successful.
