From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 12 Mar 2026 07:40:39 +0000
Message-ID: <494583.c4044657050@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4044657050
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just kicked one of the three hosts running one of my clusters to 20.2.0, and so far things are looking okay. Basic functionality in terms of `ceph -s` and the *radosgw* instances seem to work fine, however my clusters don't use a lot of fancy features (i.e. no dashboard, just prometheus metrics and S3 on the node in question), so there may be a lot of extra things this isn't catching. Plus I haven't tested the mons or the mgr in particular yet.

In case this cluster runs fine for the next day or two with one of three nodes on 20.2.0 I'll upgrade a different cluster in full to verify operation.

Just to outline a rough timeline for what amounts to checking the full server-side stuff as well as the upgrade path.
