From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ceph: 20.2.2 -> 20.2.3
Date: Tue, 18 Aug 2026 13:52:30 +0000
Message-ID: <553832.c5329156878@nixpkgs.nixlore.dev>
In-Reply-To: <553832@nixpkgs.nixlore.dev>
References: <553832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553832#issuecomment-5329156878
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kicked off [the build](https://hydra.cloud.bsocat.net/build/1263070) (beware, I'm still carrying a patch or five for other reasons, *Edit*: hey, I was able to drop one :3), will probably get around to upgrade one of my clusters in a few hours.
If @nh2 already ran an upgrade on a cluster then this LGTM, feel free to merge.

Was a bit surprised when I saw how fast the version was merged on *unstable* since I didn't see anyone confirm the upgrade runs smoothly (our tests are not testing version upgrades since nixpkgs only ever carries a single Ceph version).
I don't mind on *unstable*, but for the backport we should first upgrade at least one cluster before merging, just in case we hit an edge case that breaks clusters on upgrade but not creation.
