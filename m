From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 17:15:47 +0000
Message-ID: <442388.c3286197079@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286197079
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that we also use imperative mood in commit messages, in line with the general Git recommendations.

That's different, imho. Documentation about a function describes what this function does. Writing a commit message describes what "applying this commit *will* do". Aka "If applied, this commit will [... commit message ...]".

Ok, documentation could also be written as "If called, this function will [... return xyz ...]". Hm ;)
