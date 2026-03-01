From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Sun, 01 Mar 2026 01:04:45 +0000
Message-ID: <490382.c3978766385@nixpkgs.nixlore.dev>
In-Reply-To: <490382@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#issuecomment-3978766385
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @SuperSandro2000! I had some problems initially using  `python3Packages` because I was still figuring out how to package a python application - some dependencies I used didn't work with `python3Packages`.

Rebuilding the package with `python3Packages` showed no issues and the application behaves as expected.

I'm in the process of re-running `nixpkgs-review` and will post the results after this comment.
