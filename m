From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Mon, 05 Oct 2026 21:27:25 +0000
Message-ID: <570322.c6003284544@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6003284544
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: My only insight into the current lua status is what i learned from this post on lobse.rs: https://hisham.hm/2026/08/04/the-lua-community-needs-to-learn-to-move-on/

> If so many of these packages support lua5.5 without any further changes, why not switch the default lua for everyone to 5.5, and let stuff break and fix only if needed?

I'm inclined to just try and do this, and then later convert the `lua` attribute to an alias maybe. However we are in the process of stabilizing a new release, perhaps we should hold of on this until after branch-off?

In the meanwhile, package-wise migrations i think is the way to go. :+1:
