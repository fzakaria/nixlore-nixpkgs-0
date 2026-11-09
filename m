From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Mon, 09 Nov 2026 02:48:05 +0000
Message-ID: <583471.c6731029930@nixpkgs.nixlore.dev>
In-Reply-To: <583471@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#issuecomment-6731029930
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583471`
Commit: `3a416bbd733e210b3bab4a9fc9fdbc4ba82bb197`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- openlogi

---

openlogi
<pre>
failures:
    flow::pairing::tests::an_unconfirmed_code_times_out_on_both_computers
    flow::pairing::tests::busy_and_unreachable_computers_fail_the_attempt
    flow::pairing::tests::cancelling_tells_the_other_computer
    flow::pairing::tests::commands_need_open_pairing_and_a_code
    flow::pairing::tests::two_computers_pair_and_save_each_other
    flow::runtime::sender::tests::a_rejected_transfer_writes_nothing
    flow::runtime::sender::tests::a_slow_accept_leaves_no_time_to_write
    flow::runtime::sender::tests::an_accept_for_another_transfer_cancels_without_writing
    flow::runtime::sender::tests::an_accepted_transfer_writes_every_device_and_reports_the_result
    flow::runtime::sender::tests::device_io_suspended_before_the_writes_cancels_without_writing
    flow::runtime::sender::tests::no_write_starts_after_the_write_window
    flow::runtime::sender::tests::stopping_before_the_writes_cancels_with_shutdown
    flow::runtime::sender::tests::stopping_while_waiting_for_the_result_ends_the_transfer
    flow::runtime::tests::a_peer_hands_a_keyboard_to_this_host

test result: FAILED. 833 passed; 14 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.09s

error: test failed, to rerun pass `-p openlogi-agent-core --lib`</pre>
