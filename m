From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 08:05:43 +0000
Message-ID: <427905.c3124200120@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124200120
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think (I don't remember' sorry) I removed the `RTTI` patch because it was rejected upstream and was failing to apply downstream.

I'll add a comment for that then to avoid it happening in the future.
The referenced patch is revisioned and regularly updated but that's not readily apparent, but usually bumping it takes a bit of clicking around to get the right rev off the site and the new one should apply.
