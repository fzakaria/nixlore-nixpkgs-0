From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 23:33:47 +0000
Message-ID: <427905.c3124794183@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124794183
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested the branch rebased onto an older commit of *master* (1a689bc79a3f566b8f7e8384ffcdbf2b05026314) and it built, however given the merge to staging this wants to rebuild everything starting at *curl* which is a whole damn lot.
