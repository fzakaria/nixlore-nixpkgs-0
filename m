From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: Incorrect default permissions in the nextflow auth login command
Date: Wed, 16 Sep 2026 12:34:24 +0000
Message-ID: <563872.c5697496267@nixpkgs.nixlore.dev>
In-Reply-To: <563872@nixpkgs.nixlore.dev>
References: <563872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563872#issuecomment-5697496267
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-unstable already contains 26.04.4. I verified that the version bump commit is reachable from both master and nixos-unstable. The affected-version entry for 25.10.2@nixos-unstable therefore appears to be stale. The remaining affected branch is `nixos-26.05`, which still has 25.10.2.

I am preparing a minimal backport to update nixos-26.05 to 25.10.6 rather than bringing the 26.04 release series into the stable branch.
