From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Wed, 15 Apr 2026 21:28:24 +0000
Message-ID: <510420.r4116947575@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#pullrequestreview-4116947575
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Feel free to revert the change on 25.11 since it's a breaking one (and shouldn't have been backported) but the _original_ change is fine. It makes little sense to rebuild the entire package to add a runtime flag, and I'm against this revert on `master`.
