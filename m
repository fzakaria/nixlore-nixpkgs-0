From: "MeckeDev" <MeckeDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cs2-chat-translator: init at 0.1.0
Date: Fri, 13 Mar 2026 20:44:38 +0000
Message-ID: <499663.c4057890975@nixpkgs.nixlore.dev>
In-Reply-To: <499663@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663#issuecomment-4057890975
X-GitHub-Login: MeckeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Eval / compare job fails with:
error: evaluation aborted with the following error message:
'cannot find attribute 'cs2-chat-translator''

However:


nix-build -A cs2-chat-translator succeeds locally


treefmt / nix fmt run cleanly


It looks like Eval / compare cannot see the new attribute in the trusted pinned nixpkgs checkout. From my side the package evaluates and builds fine and this should be ready for review.
