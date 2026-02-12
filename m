From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Thu, 12 Feb 2026 10:03:06 +0000
Message-ID: <487791.c3889901900@nixpkgs.nixlore.dev>
In-Reply-To: <487791@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3889901900
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of all the options that involve setting a version, I like ~`lib.trivial.version`~ (actually `lib.trivial.release`, see https://github.com/NixOS/nixpkgs/pull/490976/) best.

I would also be fine with a solution that involves no version, and this package therefore not ending up on repology.org.
