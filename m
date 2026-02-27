From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 27 Feb 2026 04:48:32 +0000
Message-ID: <493884.c3970753312@nixpkgs.nixlore.dev>
In-Reply-To: <493884@nixpkgs.nixlore.dev>
References: <493884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493884#issuecomment-3970753312
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #494583 as a draft PR for a chunk of code which manages to build and pass basic tests, but definitely needs a few more eyes to gloss over the changes, and also ideally see a (test) cluster migrate from 19.2.3 to 20.2.0 for the server-side stuff.
In terms of client code the tests should largely be enough given that *krbd* and *cephfs* live in the kernel, so the only untested parts here would be the mount helper and the fuse code.
Feel free to test and comment.
