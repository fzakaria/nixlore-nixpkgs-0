From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: we should instantly close PRs that don't contain the automation/ai and contribution checkboxs
Date: Mon, 16 Nov 2026 17:57:11 +0000
Message-ID: <551976.c6924577500@nixpkgs.nixlore.dev>
In-Reply-To: <551976@nixpkgs.nixlore.dev>
References: <551976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551976#issuecomment-6924577500
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [proposed a CI check](https://github.com/NixOS/nixpkgs/pull/582093#issuecomment-6894523477) as kinda discussed here but thinks that both cannot coexist. Can you explain, what you mean here?

What can not co-exist is the CI-check + the idea in https://github.com/NixOS/nixpkgs/issues/578223#issuecomment-6566135305, that "to know you need to check the box, you need to actually read the policy first", which essentially boils down to: If the box is not checked, you know that the user didn't read the policy in the first place (or doesn't care). With a CI-check, they will see the failing check, see why, check the box without reading the policy. That's bad. And it's even worse, if an agent does that automatically, based on the failed CI check.
