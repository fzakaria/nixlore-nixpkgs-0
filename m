From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calamares-nixos-extensions: fetch assets externally and optimize usage
Date: Wed, 14 Oct 2026 16:52:51 +0000
Message-ID: <570583.c6173610337@nixpkgs.nixlore.dev>
In-Reply-To: <570583@nixpkgs.nixlore.dev>
References: <570583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570583#issuecomment-6173610337
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding fetching from an archived repository: I agree that it's not ideal to fetch from the archived repository, but ideally we find a better place to host them anyways. Unfortunately it's not really a perfect fit for the branding or website repositories, but I've pinged some people anyways in the linked issue, perhaps someone has a good idea. Or if you can think of a possible location, please let me know.
I still think fetching them from there is a better solution than keeping them in nixpkgs proper. We're talking about almost 4% of the tarball being installer screenshots [1], and that is simply not an acceptable resource cost in my opinion.

Also, the archived repository in question is under the NixOS org, so simply not deleting it (at least until there is a proper place for the screenshots) is completely under our control.

Regarding the conversion to smaller pngs, I respectfully don't see how that makes keeping it in Nixpkgs better. Just because they were bigger before doesn't make their current size any better.

[1] I haven't personally verified it with tarball sizes yet, this number is built on the assumption that the JPEGs won't compress well and increase tarball size close to 1:1 compared to other file types.
