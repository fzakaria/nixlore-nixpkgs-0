From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] brush: 0.4.0 -> 0.5.0
Date: Fri, 27 Nov 2026 11:50:00 +0000
Message-ID: <594067.r6087685522@nixpkgs.nixlore.dev>
In-Reply-To: <594067@nixpkgs.nixlore.dev>
References: <594067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594067#pullrequestreview-6087685522
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both build and [tests](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/45992502719/job/140483653574) passes
```plaintext
Checking:
brushinfo performs to inspect completions
expected /nix/store/y5fj6smsshs7k8jpwfd4hmr16vvi4206-expected and actual /nix/store/i94zk662bpcn0a4sgwgr84yjrrrx92y2-actual match.
OK
/nix/store/2d612b84jh333ixzi2z9kk9s7332k8rh-equal-contents-brushinfo-performs-to-inspect-completions
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594067`
Commit: `2094d03ab6b006c9302d91790502e4459cd48962`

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

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/45992262203) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
