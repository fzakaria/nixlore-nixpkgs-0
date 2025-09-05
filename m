From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glim: init at 0.2.1
Date: Fri, 05 Sep 2025 20:30:13 +0000
Message-ID: <439631.c3259673095@nixpkgs.nixlore.dev>
In-Reply-To: <439631@nixpkgs.nixlore.dev>
References: <439631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439631#issuecomment-3259673095
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439631`
Commit: [`d29268bcc6c42d9378ff9905add40d91999f6b34`](https://github.com/NixOS/nixpkgs/commit/d29268bcc6c42d9378ff9905add40d91999f6b34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d29268bcc6c42d9378ff9905add40d91999f6b34..pull/439631/head))
Merge: [`8f6bfcf0e60b9fb39711e582139c2041754d024f`](https://github.com/NixOS/nixpkgs/commit/8f6bfcf0e60b9fb39711e582139c2041754d024f)

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/17503547481

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glim

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glim

---

Error logs: `aarch64-darwin`

glim
<pre>Lazy instance has previously been poisoned

failures:
    client::api::tests::test_api_creation
    client::api::tests::test_build_pipelines_url
    client::api::tests::test_build_pipelines_url_with_date
    client::api::tests::test_build_projects_url
    client::api::tests::test_config_update
    client::api::tests::test_error_handling
    client::poller::tests::test_poller_builder
    client::poller::tests::test_poller_creation
    client::poller::tests::test_poller_shutdown
    client::poller::tests::test_spawn_poller_convenience
    client::service::tests::test_config_access
    client::service::tests::test_service_creation

test result: FAILED. 14 passed; 12 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin glim`</pre>
