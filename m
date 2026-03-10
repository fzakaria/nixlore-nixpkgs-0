From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 10 Mar 2026 07:29:33 +0000
Message-ID: <494583.c4029289752@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4029289752
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that the release notes for the package update are missing. This is a major version update, so the update should be included there, IMO.

Added in the latest push, based on b9b23b2a72edce22dc52e2b1ce69590a7fe7c703 which was the last major update.

> Also, I'm currently running nixpkgs-review, will post the result when it finishes.

I see that *aarch64* has trouble building this.
Any idea why?
I vaguely remember reading something about scopes and cross-compilation having some interaction, but the packages built here should be pure *aarch64*, so it sounds like there are some dependencies pulled in for *aarch64* which are only used there?
