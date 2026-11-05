From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Thu, 05 Nov 2026 10:07:35 +0000
Message-ID: <583471.c6655249463@nixpkgs.nixlore.dev>
In-Reply-To: <583471@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#issuecomment-6655249463
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583471`
Commit: `5ee36fdb60323591d181ffc789de7559b077a85d`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- openlogi

---

openlogi
<pre>failures:

---- activity_macos::tests::the_spi_reports_a_running_cpu_and_accepts_a_subscription stdout ----

thread &#x27;activity_macos::tests::the_spi_reports_a_running_cpu_and_accepts_a_subscription&#x27; (7216390) panicked at crates/openlogi-agent/src/activity_macos.rs:512:9:
powerd must accept an unprivileged subscription

---- binary_watch::relaunch::tests::the_successor_leaves_the_agents_process_group stdout ----

thread &#x27;binary_watch::relaunch::tests::the_successor_leaves_the_agents_process_group&#x27; (7216393) panicked at crates/openlogi-agent/src/binary_watch/relaunch.rs:131:14:
run ps: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }

failures:
    activity_macos::tests::the_spi_reports_a_running_cpu_and_accepts_a_subscription
    binary_watch::relaunch::tests::the_successor_leaves_the_agents_process_group

test result: FAILED. 83 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s

error: test failed, to rerun pass `-p openlogi-agent --bin openlogi-agent`</pre>
