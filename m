From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 12:35:32 +0000
Message-ID: <524225.r5167121113@nixpkgs.nixlore.dev>
In-Reply-To: <524225@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#pullrequestreview-5167121113
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those changes seem way more reasonable to me on the surface, and I wouldn't deep dive more, but there might still be things that have been explicitly set which already are the defaults

Also, it would be nice to have the same `finalAttrs` pattern as in the rest of nixpkgs to be able to use, notably, different versions

And why not having included the darwin sources?
