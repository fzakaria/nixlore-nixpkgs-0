From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 16:59:31 +0000
Message-ID: <442388.c3286091330@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286091330
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess industry standard for API and function docs is usually present tense, active voice, not imperative, not passive.

Example: 

“The function returns the path to the derivation.”

This also aligns with [diataxis](https://diataxis.fr/) or reference documentation. Where you describe the thing. An imperative sounds like an instruction rather than a description.

Its very common to drop the subject in API/function references:  “The function …” because it’s obvious from context and often repetitous.
