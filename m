From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: add gitHttpBackend options
Date: Mon, 29 Dec 2025 18:30:52 +0000
Message-ID: <475112.c3697210733@nixpkgs.nixlore.dev>
In-Reply-To: <475112@nixpkgs.nixlore.dev>
References: <475112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475112#issuecomment-3697210733
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we backport this with `checkExportOkFiles` defaulting to `false` to match the current behavior, and then remove the default in master for unstable/the next release? Then the release note could be simplified to say that the default has been removed. What do you think?

I feel quite strongly about removing the default at least for unstable/the next release since this just bit me and people that have been using the module should really take a look if they're currently making their private repos cloneable by anybody without realizing it.
