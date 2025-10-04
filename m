From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy: init at 1.62.0
Date: Sat, 04 Oct 2025 20:09:03 +0000
Message-ID: <447158.c3368511582@nixpkgs.nixlore.dev>
In-Reply-To: <447158@nixpkgs.nixlore.dev>
References: <447158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447158#issuecomment-3368511582
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @RossSmyth, I found some time and addressed your feedback. I also managed to drop few files, so we now ship minimum. I also replaced build in `java` and `keytool` with symlinks to nix store.

Also, apologies for the mess in labels etc, I had issues with rebasing this PR.

Let me know if you're happy with changes.
