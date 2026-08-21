From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 04:20:51 +0000
Message-ID: <554686.r4989602668@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#pullrequestreview-4989602668
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't run the tests yet, and the commit message was probably meant to be temporary, but if the tests pass this way I feel like we can merge this. It is reasonably urgent after all.

Oh right, quick update: both of my clusters are now running on 20.2.4, with all keys rotated. With the update itself being fine-ish for existing clusters (health will go to ERR, but it won't actually break anything) there's no reason (IMHO) to not backport this, other than potentially failing tests of course.
