From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Update forced renewal documentation
Date: Fri, 13 Nov 2026 22:11:00 +0000
Message-ID: <587855.r5898731651@nixpkgs.nixlore.dev>
In-Reply-To: <587855@nixpkgs.nixlore.dev>
References: <587855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587855#pullrequestreview-5898731651
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fine, and the behavior does match the previous (and current) description. I think if I were designing it, I would have a softer approach of leaving the account information around if only a new certificate is needed, only deleting the account if something is wrong with it, but I don't think that blocks this PR.
