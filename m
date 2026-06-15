From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.*: set rev to tag
Date: Mon, 15 Jun 2026 06:18:34 +0000
Message-ID: <531890.c4705101721@nixpkgs.nixlore.dev>
In-Reply-To: <531890@nixpkgs.nixlore.dev>
References: <531890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531890#issuecomment-4705101721
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I think it will as well. Perhaps more robust/sophisticated handling is a good idea.

and yeah just general rev -> tag for safety reasons. 

Maybe rewriting the script in this repo to pin the json sources file as `tag` instead of `rev` is the best solution here. Then handling things more elegantly in the builder will be easier and we can support both.
