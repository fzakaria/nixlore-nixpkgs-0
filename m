From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.ovn: fix build
Date: Thu, 11 Sep 2025 16:36:47 +0000
Message-ID: <441913.c3281786073@nixpkgs.nixlore.dev>
In-Reply-To: <441913@nixpkgs.nixlore.dev>
References: <441913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441913#issuecomment-3281786073
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side note: I'd love to understand why the change results in any rebuilds for Linux at all... (I'm also running pkgsStatic review atm, stay put.)

The change of order for `buildInputs` causes the rebuild. Not sure why, but it does.
