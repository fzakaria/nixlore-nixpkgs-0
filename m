From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] etcd: refactor, update script, version bump, pkgs-by-name migration
Date: Sat, 25 Oct 2025 18:53:43 +0000
Message-ID: <455578.c3447239266@nixpkgs.nixlore.dev>
In-Reply-To: <455578@nixpkgs.nixlore.dev>
References: <455578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455578#issuecomment-3447239266
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

[3.4 should be removed already.](https://github.com/NixOS/nixpkgs/pull/435349)
[At nixpkgs we only maintain 2 etcd versions.](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/etcd/README.md#upstream-release-cadence-and-support)
And 3.4 does not follow the same update script structure as it is now. So I'm not touching it unless it is for removing it. :-)
