From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 4.0.19.2979 -> 4.0.20.3014
Date: Mon, 28 Sep 2026 01:56:23 +0000
Message-ID: <565157.c5861937086@nixpkgs.nixlore.dev>
In-Reply-To: <565157@nixpkgs.nixlore.dev>
References: <565157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565157#issuecomment-5861937086
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir, thanks for the review. If I'm reading [this section](https://github.com/sikmir/nixpkgs-review-gha/actions/runs/36243822860/job/108409206052#step:6:3302) of the logs correctly, it seems like the `aarch64-darwin` run built the package fine but failed due to timeout before any tests could run.

Would you mind trying to run it again? As the linked log line says, the failure looks to me more like runner slowness than a regression.
