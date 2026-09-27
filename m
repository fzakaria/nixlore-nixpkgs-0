From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: 4.1.1 -> 5.0.0
Date: Sun, 27 Sep 2026 05:22:22 +0000
Message-ID: <567248.r5328947398@nixpkgs.nixlore.dev>
In-Reply-To: <567248@nixpkgs.nixlore.dev>
References: <567248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567248#pullrequestreview-5328947398
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed that the new `docs` and `json-schema` subcommands added in v5 work.
The regular `run` subcommand also works.
I also do not see existing PRs updating `buildGoModule` from go_1_26 to go_1_27.
Therefore, I approve this PR.

Below are non-blocking notes. I may open another PR to address them.

  * This version also added agent skills to the repository, so adding them to this package may keep it consistent with other packages.
ref: https://github.com/NixOS/nixpkgs/blob/af0a030d8c47ec915d485102a5b7665f24180956/doc/hooks/installAgentSkills.section.md
  * I still think pinning the Go version without an updater makes maintenance hard, as I described in https://github.com/NixOS/nixpkgs/pull/472064 and https://github.com/NixOS/nixpkgs/pull/490934. It frequently requires manual PRs, and maintainers cannot leverage merge-bot.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567248`
Commit: `d048a966f34af5ff32459f38819b44bd3ace9355`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pinact

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pinact

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pinact

Reviewed-by: kachick <kachick@users.noreply.github.com>
