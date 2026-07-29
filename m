From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: Fix build failure
Date: Wed, 29 Jul 2026 16:01:21 +0000
Message-ID: <547098.c5120338988@nixpkgs.nixlore.dev>
In-Reply-To: <547098@nixpkgs.nixlore.dev>
References: <547098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547098#issuecomment-5120338988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said... I could make a quick fix for master, and then make a second one on staging that is not conditional in case the stars gets unlucky again. In about 30 minutes.

Let's change the expression on `staging` only if we are absolutely sure it is needed. I still don't like the word `occasional` in the comment...
