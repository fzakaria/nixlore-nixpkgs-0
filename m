From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Wed, 03 Jun 2026 06:01:10 +0000
Message-ID: <525473.c4609546569@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4609546569
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can push but it's preferred to squash commits into one per package change (thus there should be only one package update directly from 0.43 to 0.45). Then don't forget to amend the PR title and header message if necessary. Otherwise if the update is not important and is a simple version bump then update bot will create a PR for it later.
