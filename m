From: "adamcik" <adamcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use production channel
Date: Tue, 01 Sep 2026 07:56:25 +0000
Message-ID: <558549.c5490789106@nixpkgs.nixlore.dev>
In-Reply-To: <558549@nixpkgs.nixlore.dev>
References: <558549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549#issuecomment-5490789106
X-GitHub-Login: adamcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, I ran into that locally when switching from the the nixpkgs to the upstream flake, which is how I even noticed this problem. I'm not sure how nixpkgs would normally handle challenges like this, I'll try and see if I can find some precedence in other packages.

But I would not consider this safe to merge without solving this.
