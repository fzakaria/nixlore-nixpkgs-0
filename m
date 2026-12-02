From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Wed, 02 Dec 2026 19:50:15 +0000
Message-ID: <581800.r6157767249@nixpkgs.nixlore.dev>
In-Reply-To: <581800@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#pullrequestreview-6157767249
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These changes allow the cargo build to complete, however one of the git tests fails.

```
failures:

---- owner::git_autocommit::mobile_tests::the_worker_offers_a_stale_lock_and_commits_after_the_click stdout ----

thread 'owner::git_autocommit::mobile_tests::the_worker_offers_a_stale_lock_and_commits_after_the_click' (13138) panicked at src-tauri/src/owner/git_mobil>
assertion `left == right` failed
  left: Err(TineBusy)
 right: Ok(Removed)


failures:
    owner::git_autocommit::mobile_tests::the_worker_offers_a_stale_lock_and_commits_after_the_click
```

Since this has a prefix of `mobile_tests`, it might not be relevant.
