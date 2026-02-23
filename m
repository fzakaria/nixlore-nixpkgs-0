From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy: remove redundant user creation
Date: Mon, 23 Feb 2026 20:30:34 +0000
Message-ID: <492803.r3843367280@nixpkgs.nixlore.dev>
In-Reply-To: <492803@nixpkgs.nixlore.dev>
References: <492803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492803#pullrequestreview-3843367280
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR!

LGTM, except that the `user` and `group` options are now unneeded, so IMO they should be removed too.
