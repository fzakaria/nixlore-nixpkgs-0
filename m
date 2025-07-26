From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sat, 26 Jul 2025 16:34:19 +0000
Message-ID: <427905.c3122131903@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3122131903
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- changed the target to *staging* due to the number of rebuilds
- as discussed in the associated issue the snappy patch was reintroduced without a downgrade
- bump said patch to the current sidestream patch version
- ~~I'll mark this as ready for review (and update the OP with the currently commented out "Resolves" and "Supersedes") statements after [the Hydra tests](https://hydra.cloud.bsocat.net/eval/432515) have succeeded~~ I have underestimated the resources required to build the *staging* based branch, I'll mark this as ready for review early
