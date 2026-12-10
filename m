From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irori-unwrapped: 1.5.0 -> 1.6.0
Date: Thu, 10 Dec 2026 20:53:50 +0000
Message-ID: <600382.c7600124250@nixpkgs.nixlore.dev>
In-Reply-To: <600382@nixpkgs.nixlore.dev>
References: <600382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600382#issuecomment-7600124250
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600382`
Commit: `a20ba6f85723a6c8e6f9ff8ad584c8c69937b193`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- irori-unwrapped
- irori

---

irori-unwrapped
<pre>test tray_hide::tests::worker_rendezvous_reclaims_all_parallel_workers_without_waiting_for_timeout ... ok
test tray_hide::tests::worker_rendezvous_times_out_cleanly_when_fewer_workers_are_idle ... ok
test tray_hide::tests::worker_rendezvous_wakes_immediately_when_cancelled_on_drop ... ok
test tray_hide::tests::worker_sweep_count_is_bounded ... ok

failures:

---- allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable stdout ----

thread &#x27;allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable&#x27; (39794) panicked at crates/irori/src/allocator.rs:503:9:
expected at least one [anon:mimalloc] VMA in /proc/self/smaps
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable

test result: FAILED. 137 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 11.20s

error: test failed, to rerun pass `-p irori --bin irori`</pre>
