From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: 4.3.2 -> 4.4.10
Date: Mon, 24 Nov 2025 10:36:20 +0000
Message-ID: <464235.c3570046412@nixpkgs.nixlore.dev>
In-Reply-To: <464235@nixpkgs.nixlore.dev>
References: <464235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464235#issuecomment-3570046412
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New processing no longer requires the `disable-revision-check` patch.

Also ran `nixpkgs-review` on x86-64:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464235`
Commit: `6831ca6f110612eb07299d536683ec398c5e00cf`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- processing

---

Looked some more into Gradle. I got it compiling and display the GUI, but it fails to initialize properly and hence can't run even basic sketches. Not sure I want to chase this down any further, though I can open a follow-up draft PR with what I have if desired.
