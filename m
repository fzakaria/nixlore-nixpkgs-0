From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 24 Jul 2025 00:32:41 +0000
Message-ID: <426401.c3111578290@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3111578290
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jup, reverting 5240499fb672c5f7e25cd84bff780062cb3cf75a does fix #426609. Haven't tested #427905, but I expect similar results.

So I guess that means reverting #406663 and then either merging the Arrow 20 or Arrow 19 fixes.
@nh2 probably has an opinion on that.

But I'll head to bed now, already caught this while literally closing my terminals so someone else please take this over given my dire lack of spoons ^^"
