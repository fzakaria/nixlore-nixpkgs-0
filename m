From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-libzfs: fix build by using zfs_2_3 instead of default zfs
Date: Tue, 03 Feb 2026 21:04:30 +0000
Message-ID: <486501.c3843676908@nixpkgs.nixlore.dev>
In-Reply-To: <486501@nixpkgs.nixlore.dev>
References: <486501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486501#issuecomment-3843676908
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it only works on stable/15 thanks to an increasing number of version-specific patch files.

Can't we apply those patches to our py-libzfs rather than use zfs_2_3 which we should remove eventually?
