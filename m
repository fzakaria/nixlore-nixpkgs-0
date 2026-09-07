From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gocron: fix flakiness
Date: Mon, 07 Sep 2026 21:04:00 +0000
Message-ID: <561014.r5135225508@nixpkgs.nixlore.dev>
In-Reply-To: <561014@nixpkgs.nixlore.dev>
References: <561014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561014#pullrequestreview-5135225508
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for working on this!
gocron is my first module I wrote completely myself, so improvements are more than welcome. 

I also tried using container tests but failed with my system configuration not being ready and the documentation not being very clear at the time.

I agree the tests were flaky, but for me it never was noticeable in practice. Still good to have, of course.

Are you interested in becoming a maintainer? I adapted the build process for 0.11.0 in my recent PR, but apart from that it is not much work to do normally. I would appreciate to have another pair of eyes handling the updates.

Reviewed-by: JuliusFreudenberger <JuliusFreudenberger@users.noreply.github.com>
