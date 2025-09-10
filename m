From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: propagate .override
Date: Wed, 10 Sep 2025 20:27:48 +0000
Message-ID: <441853.c3276400176@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853#issuecomment-3276400176
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now a lot of packages will need to expose things like `src`, `version`, `hash` or something like that

I suspect not: most packages aren’t generic builders made to build arbitrary things vaguely related to the thing they’re packaging. Rather, the cases where something so low‐level would be needed needed are precisely the cases where the choice between a multi‐version package, a generic builder function, and a vendored derivation should be made.
