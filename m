From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion-app: 0.0.20 -> 0.0.21-unstable-2025-07-11
Date: Mon, 06 Oct 2025 03:51:20 +0000
Message-ID: <448630.c3369827189@nixpkgs.nixlore.dev>
In-Reply-To: <448630@nixpkgs.nixlore.dev>
References: <448630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448630#issuecomment-3369827189
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid Thank you for the feedback! You're absolutely right about the versioning.

✅ **Updated version number**: Changed from `0.0.20-unstable-2025-07-11` to `0.0.21-unstable-2025-07-11` since this update is based on a commit newer than the upstream v0.0.20 release.

✅ **Updated PR title**: Now reflects the correct version progression from 0.0.20 to 0.0.21-unstable.

Regarding the rebase - the dependent PR #448384 (maintainer update) was indeed merged, and this branch includes those changes. The PR should be ready for review once the version fix is committed.

I have a Legion laptop and have tested both the CLI (`legion_cli --help`) and GUI (`legion_gui --help`) functionality - both work correctly without the previous Python import errors thanks to the added `pillow` dependency.
