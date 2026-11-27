From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: 0.4.0 -> 0.5.0
Date: Fri, 27 Nov 2026 10:55:18 +0000
Message-ID: <594055.r6087071519@nixpkgs.nixlore.dev>
In-Reply-To: <594055@nixpkgs.nixlore.dev>
References: <594055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594055#pullrequestreview-6087071519
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍

[Package test on x86_64-linux](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/45984634960/job/140457041902)
---
```plaintext
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.5.0 in the output of the command /nix/store/3kjbnvdg9cj303wxbjbq0p9yh7ibk145-brush-0.5.0/bin/brush --version
brush 0.5.0 (cargo:0.5.0)
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
building '/nix/store/5l9xqcdzzzrdmc78mwyvl5fwal7gz7lw-actual.drv'...
building '/nix/store/6b90fc3q8ycbyl9920hlgxsar0mw2m39-equal-contents-brushinfo-performs-to-inspect-completions.drv'...
Checking:
brushinfo performs to inspect completions
expected /nix/store/y5fj6smsshs7k8jpwfd4hmr16vvi4206-expected and actual /nix/store/i94zk662bpcn0a4sgwgr84yjrrrx92y2-actual match.
OK
/nix/store/2d612b84jh333ixzi2z9kk9s7332k8rh-equal-contents-brushinfo-performs-to-inspect-completions
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594055`
Commit: `9494c7ba40ee23d721c15d754d150056424a403e`

---
### `x86_64-linux`

  ✅ 1 package built:

- brush

---
### `aarch64-linux`

  ✅ 1 package built:

- brush

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- brush

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/45983782402) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
