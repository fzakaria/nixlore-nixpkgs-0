From: "alexstaeding" <alexstaeding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: Pin cadical version to 2.1.3 to fix bv_decide
Date: Wed, 29 Apr 2026 10:51:01 +0000
Message-ID: <514456.c4343013272@nixpkgs.nixlore.dev>
In-Reply-To: <514456@nixpkgs.nixlore.dev>
References: <514456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514456#issuecomment-4343013272
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you should put the pinned cadical, or its version, inside the attribute set so that it can be overridden by downstream code. But maybe you had good reasons not to do so? I am not the most knowledgeable person about nixpkgs.

I see what you mean but I'm not sure its necessary to over complicate this fix. AFAIK downstream can override the cadical package anyways, so its not necessary to add a second cadicalVersion input.

This PR is really just for a fully working lean binary until upstream supports cadical 3.
