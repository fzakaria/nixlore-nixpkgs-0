From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: support Linux 7.3
Date: Tue, 27 Oct 2026 14:45:55 +0000
Message-ID: <579666.r5669044735@nixpkgs.nixlore.dev>
In-Reply-To: <579666@nixpkgs.nixlore.dev>
References: <579666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579666#pullrequestreview-5669044735
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No, we do not backport non-critical fixes to stable ZFS, as we want to minimize using source that has not been integration tested by upstream, and we do not want to support (in stable ZFS) Kernel versions that upstream does not support. 

Updating zfs_unstable as specified in its file is fine, but it does not seem that branch has Linux 7.3 compat yet.
