From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 22 Jan 2026 00:03:10 +0000
Message-ID: <480141.c3781742403@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3781742403
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I've temporarily pushed https://github.com/NixOS/nixpkgs/pull/482470 here for testing purposes, will drop shortly)

---

EDIT:

Interestingly the "test" `pull_request` workflow didn't run (maybe because of the merge conflicts?), so I wasn't able to validate _this_ PR against https://github.com/NixOS/nixpkgs/pull/482470.

However, the `pull_request_target` did run and this time it had enough base objects to fetch the ci-pin-bump commit. Therefore, [CI passes](https://github.com/NixOS/nixpkgs/actions/runs/21230388865?pr=480141#summary-61088312402)(!)

This doesn't mean https://github.com/NixOS/nixpkgs/pull/482470 is irrelevant; it is still likely that future ci-bumps will run into the same issue with being unable to fetch the ci-pin-bump commit in a shallow clone. It may also be an issue again here, once rebased.
