From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Fri, 19 Jun 2026 08:34:30 +0000
Message-ID: <518310.c4749900671@nixpkgs.nixlore.dev>
In-Reply-To: <518310@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#issuecomment-4749900671
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens done.

Bumped `herdr` to 0.7.0, rebased on current `master`, disabled checks instead of carrying brittle Nix-only test patches, and updated the PR body for the automation/AI policy. AI assistance was used and is disclosed in the package commit trailer and PR body.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD -b f60bf3d1ece330f80b3933c69912d376b8898f9d -p herdr --run "herdr --version" --print-result`
Commit: `fd20a35f1ad201557ef830e3e3a81c8c71c40946`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- herdr

Basic binary check: `herdr --version` printed `herdr 0.7.0`.
