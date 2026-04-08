From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 08 Apr 2026 16:18:23 +0000
Message-ID: <494583.c4207759911@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4207759911
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ceph `v20.2.1` released, I checked for all patches whether they are now no longer needed, see below comments (2 should be no longer needed).
> 
> I'm currently building that newer version as well.

I went ahead and cherry-picked your commit (6486c804349addae0dad944c570a4ad9e3655732).
In addition to that I went through the diff (like, the actual proper diff between relevant blobs) and put a list of changes in the commit message of the v20.2.0 version bump.
The diff for the v20.2.1 kind of speaks for itself so I left it as-is.

Still running the tests locally one last time before pushing the above.
At that point I'll resolve the conversations for the patches you opened.

Thank you very much for chiming in, I would've almost definitely missed the 20.2.1 release myself.
