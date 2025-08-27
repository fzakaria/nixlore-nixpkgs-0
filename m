From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add sysupdated flag
Date: Wed, 27 Aug 2025 17:58:45 +0000
Message-ID: <437589.c3229194623@nixpkgs.nixlore.dev>
In-Reply-To: <437589@nixpkgs.nixlore.dev>
References: <437589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437589#issuecomment-3229194623
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Further: This PR adds the override interface, but does not actually make use of the flag. It should probably be passed to `mesonFlags` somewhere.

Oh, you are right. This line just got lost during rebasing on latest master because this commit (https://github.com/NixOS/nixpkgs/commit/f7080c060690365e55364dc5320099bed67f69c8) already added the change that i also wanted to add. So this PR is obsolete. Thank you for the quick feedback.
