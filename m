From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: fix build with gcc15
Date: Tue, 02 Dec 2025 18:01:50 +0000
Message-ID: <467021.c3603313161@nixpkgs.nixlore.dev>
In-Reply-To: <467021@nixpkgs.nixlore.dev>
References: <467021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467021#issuecomment-3603313161
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-nixos is for the changes that affect nixos tests: https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests

It normally gets merge weekly into the main branch and also along with staging-next cycles but is more frequent.

Needs a rebase to exclude non-related commits from the merge-base
