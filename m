From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 02 Oct 2026 02:00:32 +0000
Message-ID: <569044.c5944199427@nixpkgs.nixlore.dev>
In-Reply-To: <569044@nixpkgs.nixlore.dev>
References: <569044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569044#issuecomment-5944199427
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> these logs look like you just need to backport something like https://github.com/ceph/ceph/commit/91231d89b2d8af6a101b0ceb85c8e1e472cc2eb3

Thank you very much for pointing out the appropriate upstream diff!

I just had a go at pulling in both the commit, as well as the entire PR that commit is from, however neither applies cleanly, and it doesn't look like the relevant *Formatter.h* has been touched on the *tentacle* branch yet.
So for now it looks like we'll have to vendor the patch for this.
