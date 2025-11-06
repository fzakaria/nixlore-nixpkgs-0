From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Thu, 06 Nov 2025 22:23:55 +0000
Message-ID: <459159.c3499611453@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3499611453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't changed it. I used my external DB which I'm already using for the docker instance.

Do you mind testing if the same happens in a fresh install on NixOS after changing the machine learning model?
Maybe the issue is with some directory stored in the database that's valid on Debian but not on NixOS?
