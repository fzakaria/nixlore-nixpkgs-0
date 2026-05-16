From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acgtk: fix build on darwin and add update-script
Date: Sat, 16 May 2026 15:20:37 +0000
Message-ID: <520924.r4303819577@nixpkgs.nixlore.dev>
In-Reply-To: <520924@nixpkgs.nixlore.dev>
References: <520924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520924#pullrequestreview-4303819577
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- 👍 Overall change looks good to me.
- 🤨 The 3 commits (04c0f1f9f23cf64549d29035339f249ca10bbe8e, 3f0b123b16a36df1370fdc7f9d038aacdb5f3b39 and c4187a3b0d47f58d25772b0beb7f902d851d3b27) should be squashed (and the resulting one optionally split into 2 commit: one fixing the Darwin build and one adding the update script).
- ✔️ still builds on `x86_64-linux`:

  ## `nixpkgs-review` result

  Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

  Command: `nixpkgs-review pr 520924`
  Commit: `c4187a3b0d47f58d25772b0beb7f902d851d3b27`

  ---
  ### `x86_64-linux`

    :white_check_mark: 1 package built:

- acgtk

- `acg --version` and `acgc --version` work as expected
