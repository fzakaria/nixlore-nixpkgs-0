From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 04:51:28 +0000
Message-ID: <552866.rc3790970101@nixpkgs.nixlore.dev>
In-Reply-To: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3790970101
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

> The check applies to both MELPA variants. Consequently, explicitly building the
currently incompatible melpaStablePackages.telega now fails early with an
actionable version error instead of producing a package that telega rejects at
runtime.

This is just factually incorrect.

> The Stable derivation exercises the negative path and fails with
telega requires TDLib <= 1.8.0, but nixpkgs provides 1.8.66.

No, this won't happen.

> AI disclosure: The implementation, testing, commit message, and PR description
were prepared with OpenAI Codex (GPT-5) and manually reviewed

I am not sure how you manually review the testing, but the above hallucination is not caught by you.
