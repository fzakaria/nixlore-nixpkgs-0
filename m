From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Mon, 05 Oct 2026 22:49:41 +0000
Message-ID: <570322.c6004781685@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6004781685
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm inclined to just try and do this, and then later convert the `lua` attribute to an alias maybe. However we are in the process of stabilizing a new release, perhaps we should hold of on this until after branch-off?

This was actually triggered due to #569726, so I don't think trying to complete this before the release is a terrible idea.
Though that thread (and #323083) goes over a lot of the issues in doing so.

> In the meanwhile, package-wise migrations i think is the way to go. 👍

Yep, and I think per-package migrations is the right move even in the future.

The issue with nixpkgs and that blog post is that `lua51Packages` and `lua55Packages` are constructed from the same sources, so we can't support older Lua versions in the same way.
