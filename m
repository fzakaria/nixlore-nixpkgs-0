From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nukeReferences/removeReferencesTo: use `replaceVarsWith` instead of `substituteAll`
Date: Wed, 28 Jan 2026 17:39:21 +0000
Message-ID: <484772.r3718086547@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772#pullrequestreview-3718086547
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In both of these cases I think we can use `replaceVarsWith` to actually *be* the derivation build helper, rather than `stdenvNoCC.mkDerivation`, since it supports making its target executable and placing it inside a directory.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
