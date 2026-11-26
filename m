From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.dumb-http-signed-tag: restore dumb protocol testing
Date: Thu, 26 Nov 2026 09:48:00 +0000
Message-ID: <593518.c7188488339@nixpkgs.nixlore.dev>
In-Reply-To: <593518@nixpkgs.nixlore.dev>
References: <593518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593518#issuecomment-7188488339
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging the other folk involved in #426056, which discussed some of the implications of this test failing, and what we could do about it: @philiptaron @SigmaSquadron.

This PR is closest to option 1 from my proposed approaches in that issue: "Decide we don't care enough to do anything right now, close this issue. That's probably the default."  Clearly this PR is doing _something_, but it doesn't meaningfully address this test being dependent on a third-party repository.
