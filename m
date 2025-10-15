From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: fix heap buffer overflow in SSH custom credential handling
Date: Wed, 15 Oct 2025 21:48:18 +0000
Message-ID: <452376.c3408426520@nixpkgs.nixlore.dev>
In-Reply-To: <452376@nixpkgs.nixlore.dev>
References: <452376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452376#issuecomment-3408426520
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After merge, I'll follow up with a revert of e06b70b for the staging-nixos workflow. This PR can go into `master` afaict.
