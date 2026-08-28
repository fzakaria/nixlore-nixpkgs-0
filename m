From: "drnfc" <drnfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph: Module 'cephadm' has failed dependency: loading asyncssh library:No module named 'asyncssh'
Date: Fri, 28 Aug 2026 19:30:14 +0000
Message-ID: <557347.c5456892373@nixpkgs.nixlore.dev>
In-Reply-To: <557347@nixpkgs.nixlore.dev>
References: <557347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557347#issuecomment-5456892373
X-GitHub-Login: drnfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around it with overrides, but the more I worked with it, bare metal cephadm is kind of an antipattern in nix.  Perhaps it would make more sense to be podman managed ceph adm, but I just reverted and went back to the declarative approach
