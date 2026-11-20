From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 14:08:55 +0000
Message-ID: <590580.c7041625779@nixpkgs.nixlore.dev>
In-Reply-To: <590580@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#issuecomment-7041625779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590580`
Commit: `5f62876a305bba5a4369a032daa14c8d9e08dddd`

---
### `x86_64-linux`

  ✅ 1 package built:

- codediff

---
### `aarch64-linux`

  ✅ 1 package built:

- codediff

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- codediff

---

codediff
<pre>thread &#x27;protocol::repository_path_with_spaces_is_accepted&#x27; (22738851) panicked at crates/watcher/tests/binary/process.rs:135:14:
codediff-watcher must produce a complete line: Disconnected

---- workload::mixed_repository_workload_stays_responsive stdout ----

thread &#x27;workload::mixed_repository_workload_stays_responsive&#x27; (22738924) panicked at crates/watcher/tests/binary/process.rs:135:14:
codediff-watcher must produce a complete line: Disconnected

failures:
    protocol::git_state_changes_cross_the_process_boundary
    protocol::idle_repository_emits_only_ready
    protocol::ready_precedes_refresh_and_both_are_complete_json_lines
    protocol::refresh_write_to_closed_stdout_stops_process
    protocol::repository_path_with_spaces_is_accepted
    workload::mixed_repository_workload_stays_responsive

test result: FAILED. 4 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.39s

error: test failed, to rerun pass `-p watcher --test binary`</pre>
