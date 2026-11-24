From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 3.1.0 -> 3.2.0
Date: Tue, 24 Nov 2026 20:31:50 +0000
Message-ID: <588542.c7143686995@nixpkgs.nixlore.dev>
In-Reply-To: <588542@nixpkgs.nixlore.dev>
References: <588542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588542#issuecomment-7143686995
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry i didn't came back to this. Yes, generally it's preferred to devendor dependencies within nixpkgs. So not running the scripts seems aligned with that goal.

You are correct with the assumption that the test is now passing. Thanks! :)

I triggered a nixpkgs-review run (to see all plattforms) and i'll undraft the PR once that succeeds: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45481019246

You should then be able to use the merge bot if you so wish.
