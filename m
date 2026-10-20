From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: godot_4_7
Date: Tue, 20 Oct 2026 21:53:12 +0000
Message-ID: <575473.c6302498049@nixpkgs.nixlore.dev>
In-Reply-To: <575473@nixpkgs.nixlore.dev>
References: <575473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575473#issuecomment-6302498049
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5\. i'm still getting this error when attempting to build today - what am i missing?

You are missing building from `master` branch. (Which is the correct reference.)
The package is fine, I've just built and confirmed it.

Also, it has already reached unstable, see: https://nixpk.gs/pr-tracker.html?pr=575619
