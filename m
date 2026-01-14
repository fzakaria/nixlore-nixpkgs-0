From: "karol-broda" <karol-broda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 18:37:31 +0000
Message-ID: <479368.c3751042536@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3751042536
X-GitHub-Login: karol-broda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looked into disabling the self-update since it fails on nixos anyway (read-only store). wrote down what i tried/found here:
https://gist.github.com/karol-broda/3491df132865ffb3a3cddcde1848fdd9

tl;dr: no env var or runtime flag to disable it, Branch is hardcoded at compile time. it fails gracefully though, just logs an error and keeps running

might dig deeper later
