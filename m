From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ligolo-ng: refactor
Date: Tue, 04 Nov 2025 12:49:24 +0000
Message-ID: <458429.r3416282906@nixpkgs.nixlore.dev>
In-Reply-To: <458429@nixpkgs.nixlore.dev>
References: <458429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458429#pullrequestreview-3416282906
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built passthru tests on `x86_64-linux` (nixpkgs-review seems to get confused about mingw, but should be fine)

Things checked:
- builds (linux and windows)
- old repo redirects to the new repo
- homepage and changelog links work
- overall approach makes sense

I did *NOT* check whether the program itself works. I am too unfamiliar with ligolo to adequately judge this. However, i see motivation to keep maintaining the package here, and i am reasonably certain the changes done here don't actually break functionality.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
