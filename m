From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Thu, 30 Oct 2025 22:04:06 +0000
Message-ID: <454559.r3401814621@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#pullrequestreview-3401814621
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still have not addressed Wolfgang's earlier comment: this PR should have 0 rebuilds, so any rebuild-causing changes (like 93eb718cb8e7262fa8f5470c3999e4fd9076006e) should not be in this PR.
