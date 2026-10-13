From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftpm: fix Swift Testing on Darwin
Date: Tue, 13 Oct 2026 00:43:11 +0000
Message-ID: <573273.c6135467266@nixpkgs.nixlore.dev>
In-Reply-To: <573273@nixpkgs.nixlore.dev>
References: <573273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573273#issuecomment-6135467266
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I tried building `swift.tests.swift-testing`, but it fails:
* The default deployment target is too old. It needs to be at least 10.15; and
* `swiftpmCheckHook` needs updating to disable XCTest on Darwin.

I have these fixed on my branch 6.4.0 branch. I am going to start splitting it up and cherry-picking changes into separate PRs soon. I would like to merge this and follow up on the above with those changes.
