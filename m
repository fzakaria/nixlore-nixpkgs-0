From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.google-cloud-core: 2.5.0 -> 2.8.0, adopt
Date: Mon, 07 Dec 2026 20:22:19 +0000
Message-ID: <595880.r6228978096@nixpkgs.nixlore.dev>
In-Reply-To: <595880@nixpkgs.nixlore.dev>
References: <595880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595880#pullrequestreview-6228978096
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Confirmed upstream archival and migration to the new repo used. Verified FOD hashes and builds.

Checked a few select packages:

- [ ] qemuFull
- [ ] sambaFull
- [x] snakemake

The former two failed due to a checkPhase failure in `python3.14-google-cloud-bigquery` that does look like it could be relevant as it mentions grpc. Looking upstream it looks like it also migrated to this new repo.
