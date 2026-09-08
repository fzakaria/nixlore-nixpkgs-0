From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmad: enable strictDeps, enable structuredAttrs, modernize
Date: Tue, 08 Sep 2026 13:13:28 +0000
Message-ID: <561069.r5142161532@nixpkgs.nixlore.dev>
In-Reply-To: <561069@nixpkgs.nixlore.dev>
References: <561069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561069#pullrequestreview-5142161532
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks fine. diffoscoped both the outputs, and the only changes were self-references to paths.

the --replace-fail changes will conflict with #560413 since we drop that block entirely there, but we'll just rebase that if you want to send this.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
