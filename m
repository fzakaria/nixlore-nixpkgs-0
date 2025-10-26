From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 18:58:20 +0000
Message-ID: <427017.c3448801493@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#issuecomment-3448801493
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In https://github.com/NixOS/nixpkgs/pull/455735, inherit is removed to get better sorting - so I guess we don't need to add support for it here either.

I would keep it: this script can also be used for e.g. python-aliases, which has inherit.

> what's the current state of the PR? Do you need to put some work into it first, or do you need more review first? It would be great to get this done before the release.

I guess it's ready now! Should actually running the script on the aliases file be a separate PR, or done in this one? I had envisioned doing it separately, I think.
