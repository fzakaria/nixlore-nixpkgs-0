From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 01:50:52 +0000
Message-ID: <442652.c3290211851@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3290211851
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be less of a "switch off 3.11" rather than a ["switch to 3.12"](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L63).

same thing, and also, literally what I said lol

> Reporting this against `ceph` because I believe it'd be better to update the package and switch to python 3.12 and avoid the python311Packages.tkinter failure entirely



> However given that we're talking about the unstable release channel as well as [a Python version supported upstream by 19.2.3](https://github.com/ceph/ceph/blob/c92aebb279828e9c3c1f5d24613efca272649e62/do_cmake.sh#L23)

and that was linked above by djds

at this point, I'd send a PR myself, but I really don't want to take responsibility for ceph (I don't even know what it is even after looking at the website). But sure, point taken about the dev vs prod releases.
