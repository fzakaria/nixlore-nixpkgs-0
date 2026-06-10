From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: segfault in ObjectSynchronizer::inflate
Date: Wed, 10 Jun 2026 06:29:39 +0000
Message-ID: <526834.c4667220482@nixpkgs.nixlore.dev>
In-Reply-To: <526834@nixpkgs.nixlore.dev>
References: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834#issuecomment-4667220482
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue completely reproducible on our prod cluster, but not on staging and was also unable to determine exactly where things have gone wrong. Trying to use temurin-bin now. I too believe something is very fishy with openjdk post 26.05.
