From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Wed, 04 Nov 2026 02:22:15 +0000
Message-ID: <480375.c6620810154@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#issuecomment-6620810154
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it's been so long! 
Package move to `by-name` has already been merged in #529731, no need to address that here anymore.

I've noticed openconnect has made two releases last June, so I guess we can use `nix-update-script` instead of `unstableGitUpdater`. @Pandapip1 You suggested following `master` branch earlier, but tags make more sense now?
