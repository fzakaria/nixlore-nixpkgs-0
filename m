From: "everettjf" <everettjf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microclaw: init at 0.9.0
Date: Thu, 08 Oct 2026 05:15:14 +0000
Message-ID: <498144.c6052836624@nixpkgs.nixlore.dev>
In-Reply-To: <498144@nixpkgs.nixlore.dev>
References: <498144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498144#issuecomment-6052836624
X-GitHub-Login: everettjf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to `microclaw: init at 0.9.0` (same branch, force-pushed as suggested). Thanks @nilo85 for the thorough test on NixOS 26.05 — agreed that a `services.microclaw` module should be a separate follow-up rather than part of this init PR.

The package builds on x86_64-linux with tests and `versionCheckHook`; the remaining platform builds are queued on ofborg. @Sigmanificient, since you looked at this earlier, would you have time for a review? Happy to address any feedback.
