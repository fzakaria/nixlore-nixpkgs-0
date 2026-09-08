From: "AIBlizzard" <AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apollo: init at 0.5.1
Date: Tue, 08 Sep 2026 13:21:39 +0000
Message-ID: <560817.c5585810823@nixpkgs.nixlore.dev>
In-Reply-To: <560817@nixpkgs.nixlore.dev>
References: <560817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560817#issuecomment-5585810823
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the detailed feedback, @RossSmyth — you're right on both points.

1. **PR template:** I had been reformatting it (dropping the reference links and
   adding my own sections). I've reapplied it as-is — same structure, checklist
   and link definitions — and only filled in the summary and the boxes that
   genuinely apply.

2. **Automation/AI policy:** I ticked the box without having done what the
   policy actually requires. It mandates an `Assisted-by:` Git commit trailer
   (tool + primary model) on AI-assisted commits, which mine were missing. I've
   added that trailer to all commits in the PR and kept the disclosure in the
   PR summary as well.

I've also added a NixOS module test (`nixos/tests/apollo.nix`, exposed as
`apollo.passthru.tests.apollo`) so the `passthru.tests` box is backed by a real
test, and pushed everything. Reopening the PR.

Thanks again for the pointers.
