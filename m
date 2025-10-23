From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.13 -> 2.2.14
Date: Thu, 23 Oct 2025 18:47:57 +0000
Message-ID: <454793.c3438601459@nixpkgs.nixlore.dev>
In-Reply-To: <454793@nixpkgs.nixlore.dev>
References: <454793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454793#issuecomment-3438601459
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I don't have a darwin machine to debug this. How can I go about this?

You should ignore this `nixpkgs-review` (`-gha`) spam.

`miniflux` does build on `-darwin`, just not with the sandbox enabled, which is no big deal. And, more importantly, this isn't a sudden regression caused by your version bump. Instead, this has been the case for quite some time now.
