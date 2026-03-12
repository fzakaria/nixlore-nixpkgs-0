From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: 7.0.1 -> 7.2.0
Date: Thu, 12 Mar 2026 19:13:52 +0000
Message-ID: <499278.r3939101568@nixpkgs.nixlore.dev>
In-Reply-To: <499278@nixpkgs.nixlore.dev>
References: <499278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499278#pullrequestreview-3939101568
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hello,

Thank you for your first PR, and welcome to the Nix project.

No worries at all about force-pushing to your PR. We are quite used to that, and it is not a problem for reviewers. Having a clean and coherent Git history is generally more important.

That said, I do have one small non-blocking remark. I noticed that the long commit description contains a link to the changelog. In general, that is not really necessary, especially when we cannot be sure the URL will remain reliable in the future. When possible, it is better to reference the changelog directly from the Git repository itself.

In this particular case, the GitHub release page is not especially useful: https://github.com/FortAwesome/Font-Awesome/releases/tag/7.2.0

Including a link to the diff would therefore be more helpful: https://github.com/FortAwesome/Font-Awesome/compare/7.0.1..7.2.0

Reviewed-by: drupol <drupol@users.noreply.github.com>
