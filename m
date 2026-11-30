From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 15:10:55 +0000
Message-ID: <552103.r6114716794@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#pullrequestreview-6114716794
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM except release notes targeting 26.11 instead of 27.05. I did not test whether it works with 0.15 or not and went straight for the migration.

Here's [my working config](https://gist.github.com/azahi/8a3e44f278a14e7598a4f186c6e41c31) if anyone is interested. <strike>The only thing I didn't manage to figure out is role assignment based on OIDC claims (not a stalwart problem, my kanidm config needs a bit of work).</strike> Unfortunately claim maps are not intended to be used for role assignment. They are instead used for groups.

Reviewed-by: azahi <azahi@users.noreply.github.com>
