From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-sdk: disable tests that require network access
Date: Thu, 06 Nov 2025 00:16:08 +0000
Message-ID: <458917.c3494197290@nixpkgs.nixlore.dev>
In-Reply-To: <458917@nixpkgs.nixlore.dev>
References: <458917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458917#issuecomment-3494197290
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458917`
Commit: `ad90d6231b685f8737a490abb4211cb133839437`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- home-assistant-component-tests.slack
- ntfy
- ntfy.dist
- prowler
- prowler.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python312Packages.slack-sdk
- python312Packages.slack-sdk.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.slack-sdk
- python313Packages.slack-sdk.dist

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- home-assistant-component-tests.slack
- ntfy
- ntfy.dist
- prowler
- prowler.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python312Packages.slack-sdk
- python312Packages.slack-sdk.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.slack-sdk
- python313Packages.slack-sdk.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- ntfy
- ntfy.dist
- prowler
- prowler.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.slack-sdk
- python313Packages.slack-sdk.dist

  :white_check_mark: 4 packages built:

- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python312Packages.slack-sdk
- python312Packages.slack-sdk.dist

---
### `aarch64-darwin`

  :white_check_mark: 12 packages built:

- ntfy
- ntfy.dist
- prowler
- prowler.dist
- python312Packages.slack-bolt
- python312Packages.slack-bolt.dist
- python312Packages.slack-sdk
- python312Packages.slack-sdk.dist
- python313Packages.slack-bolt
- python313Packages.slack-bolt.dist
- python313Packages.slack-sdk
- python313Packages.slack-sdk.dist

---

Error logs: `x86_64-darwin`

python313Packages.slack-sdk
<pre>
tests/slack_sdk_async/web/test_web_client_coverage.py::TestWebClientCoverage::test_coverage
tests/slack_sdk_async/web/test_web_client_coverage.py::TestWebClientCoverage::test_legacy_coverage
  /nix/var/nix/builds/nix-15160-2156325322/source/slack_sdk/web/internal_utils.py:298: UserWarning: The top-level `text` argument is missing in the request payload for a chat.postEphemeral call - It&#x27;s a best practice to always provide a `text` argument when posting a message. The `text` argument is used in places where content cannot be rendered such as: system push notifications, assistive technology such as screen readers, etc.
    warnings.warn(missing_text_message, UserWarning)

tests/slack_sdk_async/web/test_web_client_coverage.py::TestWebClientCoverage::test_coverage
tests/slack_sdk_async/web/test_web_client_coverage.py::TestWebClientCoverage::test_legacy_coverage
  /nix/var/nix/builds/nix-15160-2156325322/source/slack_sdk/web/internal_utils.py:298: UserWarning: The top-level `text` argument is missing in the request payload for a chat.postMessage call - It&#x27;s a best practice to always provide a `text` argument when posting a message. The `text` argument is used in places where content cannot be rendered such as: system push notifications, assistive technology such as screen readers, etc.
    warnings.warn(missing_text_message, UserWarning)

tests/slack_sdk_async/web/test_web_client_coverage.py::TestWebClientCoverage::test_coverage
tests/slack_sdk_async/web/test_web_client_coverage.py::TestWebClientCoverage::test_legacy_coverage
  /nix/var/nix/builds/nix-15160-2156325322/source/slack_sdk/web/internal_utils.py:298: UserWarning: The top-level `text` argument is missing in the request payload for a chat.update call - It&#x27;s a best practice to always provide a `text` argument when posting a message. The `text` argument is used in places where content cannot be rendered such as: system push notifications, assistive technology such as screen readers, etc.
    warnings.warn(missing_text_message, UserWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/web/test_web_client.py::TestWebClient::test_issue_690_oauth_access - ConnectionResetError: [Errno 54] Connection reset by peer
= 1 failed, 869 passed, 5 skipped, 26 deselected, 123 warnings in 244.35s (0:04:04) =</pre>
