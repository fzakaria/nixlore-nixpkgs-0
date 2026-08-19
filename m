From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ceph: 20.2.2 -> 20.2.3
Date: Wed, 19 Aug 2026 23:11:12 +0000
Message-ID: <553832.r4977558745@nixpkgs.nixlore.dev>
In-Reply-To: <553832@nixpkgs.nixlore.dev>
References: <553832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553832#pullrequestreview-4977558745
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After removing the one patch that was merged since the last version, the build succeeded, and the cluster is happily running the new version. Apparently there was a scrub error while 2 out of 3 nodes were running the new version, but after the last node rebooting and another scrub the error has vanished so I'll chalk that up to chance. At the very least S3 is doing exactly what it's supposed to do after the full upgrade so this LGTM IMHO.

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
