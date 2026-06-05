From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.generated: set for script-created package sets
Date: Fri, 05 Jun 2026 21:09:03 +0000
Message-ID: <528290.c4635541471@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290#issuecomment-4635541471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my diff: https://github.com/tweag/nixpkgs/commit/5034648fb077bf137181efb5f400beba11834d34

It's not complete nor entirely correct, but a start. There's a bunch of position fixups as well, which are often used to determine whether something lives in a generated file when there's no other way.

I'll probably be able to submit a PR for this this month along with the RFC#180 work
