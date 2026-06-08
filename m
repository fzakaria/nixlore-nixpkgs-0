From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dos2unix: 7.5.5 -> 7.5.6
Date: Mon, 08 Jun 2026 21:13:41 +0000
Message-ID: <528086.r4453487860@nixpkgs.nixlore.dev>
In-Reply-To: <528086@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086#pullrequestreview-4453487860
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left some suggestions. Also, dos2unix is a heavily used dependency, these changes (and the version bump) will trigger mass rebuilds across nixpkgs. You'll need to change the base branch of this PR from master to staging.
