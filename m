From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Tue, 17 Mar 2026 20:42:11 +0000
Message-ID: <499454.r3963494873@nixpkgs.nixlore.dev>
In-Reply-To: <499454@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#pullrequestreview-3963494873
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- First commit message should probably say `python3Packages.threat9-test-bed`, not `python3Packages.threat9-test-bad`.
- `rsf` binary fails to run with `ModuleNotFoundError: No module named 'telnetlib'`. standard-telnetlib should do the trick. Upstream uses telnetlib3 (not in nixpkgs) but [apparently](https://pypi.org/project/telnetlib3/) they also just distribute the old stdlib module as-is.
