From: "AIBlizzard" <AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hermes: init at 0.6.0
Date: Tue, 08 Sep 2026 13:23:26 +0000
Message-ID: <561261.c5585834130@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261#issuecomment-5585834130
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @RossSmyth — following up on the feedback you left on the previous
submission (#560817, now closed). You were right on both points:

1. **PR template:** I had been reformatting it (dropping the reference links
   and adding my own sections). I've reapplied it as-is — same structure,
   checklist and link definitions — and only filled in the summary and the
   boxes that genuinely apply.

2. **Automation/AI policy:** I ticked the box without having done what the
   policy actually requires. It mandates an `Assisted-by:` Git commit trailer
   (tool + primary model) on AI-assisted commits, which were missing. I've
   added that trailer to every commit in this PR and kept the disclosure in
   the PR summary as well.

I've also added a NixOS module test (`nixos/tests/apollo.nix`, exposed as
`apollo.passthru.tests.apollo`) so the `passthru.tests` box is backed by a
real test. This is a fresh PR because rewriting the commit trailers to add the
required `Assisted-by:` trailer invalidated the previous branch/PR.

Thanks again for the pointers.
