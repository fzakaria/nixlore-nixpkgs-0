From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slack-sdk: disable failing tests on darwin
Date: Sun, 15 Nov 2026 14:41:36 +0000
Message-ID: <588578.c6896261947@nixpkgs.nixlore.dev>
In-Reply-To: <588578@nixpkgs.nixlore.dev>
References: <588578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588578#issuecomment-6896261947
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FAILED tests/slack_sdk/audit_logs/test_client.py::TestAuditLogsClient::test_schemas - RuntimeError: Mock web API server failed to start on port 8888 within 5s (p...

Both `python313Packages.slack-sdk` and `python314Packages.slack-sdk` fought over the port 8888 and that failed `python314Packages.slack-sdk` and its dependents. Unrelated to the PR.
