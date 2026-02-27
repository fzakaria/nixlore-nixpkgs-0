From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: 2.4.0 -> 2.4.1
Date: Fri, 27 Feb 2026 11:47:27 +0000
Message-ID: <494652.c3972505668@nixpkgs.nixlore.dev>
In-Reply-To: <494652@nixpkgs.nixlore.dev>
References: <494652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494652#issuecomment-3972505668
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<blockquote>

  :x: 3 packages failed to build:

- treefmt.tests.buildConfigEmpty
- treefmt.tests.buildConfigExample
- treefmt.tests.buildConfigModules

</blockquote>

These also fail on master: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/22483347654

Not sure why it's only on darwin, though.
