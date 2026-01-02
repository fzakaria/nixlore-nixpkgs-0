From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: add gitHttpBackend options
Date: Fri, 02 Jan 2026 15:38:33 +0000
Message-ID: <475112.c3705605514@nixpkgs.nixlore.dev>
In-Reply-To: <475112@nixpkgs.nixlore.dev>
References: <475112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475112#issuecomment-3705605514
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would an assertion or warning for this invariant make sense?

I also considered that. The thing is there's an `extraConfig` option and having the strict-export in there couldn't be easily detected. What do you think?

I'd consider it a security fix. I'll add some tests :)
