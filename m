From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Mon, 10 Nov 2025 18:06:57 +0000
Message-ID: <459159.c3513231351@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3513231351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to keep my external server and the data there, why this doesn't work?

You'll have to look at the Postgres database and see if anything Debian-specific is in there.
Or maybe you're lucky and it's just an issue with the config you're using. Could you download your `immich-config.json` and post it here?
