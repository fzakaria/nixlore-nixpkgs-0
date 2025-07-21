From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.setuptools-git: hardcode path to git executable
Date: Mon, 21 Jul 2025 21:08:00 +0000
Message-ID: <427223.c3098958709@nixpkgs.nixlore.dev>
In-Reply-To: <427223@nixpkgs.nixlore.dev>
References: <427223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427223#issuecomment-3098958709
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do a proper review on `setuptools-git` tomorrow evening.

The drops of the thing from packages should be good assuming the package output stays the same. I'll try to verify that using diffoscope. With build tools, if the build output stays the same and the build still succeeds, it should be completely safe to remove them.
