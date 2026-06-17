From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytest-kafka: drop
Date: Wed, 17 Jun 2026 18:51:24 +0000
Message-ID: <532742.c4734121811@nixpkgs.nixlore.dev>
In-Reply-To: <532742@nixpkgs.nixlore.dev>
References: <532742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532742#issuecomment-4734121811
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to have a look at the issue with `swh-export` these days.

I already fixed it. The issue was that luigi brought in Python 3.13.
