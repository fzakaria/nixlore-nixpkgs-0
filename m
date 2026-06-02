From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest.gitlab.runner: improvements and refactor
Date: Tue, 02 Jun 2026 14:53:38 +0000
Message-ID: <520953.r4410896815@nixpkgs.nixlore.dev>
In-Reply-To: <520953@nixpkgs.nixlore.dev>
References: <520953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520953#pullrequestreview-4410896815
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems unmaintainable to me. A lot of files that have implicit expectations how a NixOS system work. I can imagine quite a lot of changes that will break this test. I don't want to keep changing the test as it will be an awful lot of work.
This is already the case for the existing test, I know. I would also not have merged that one if I had time to review it.

On a technical level I didn't review this in detail. I noticed some `# TODO`, e.g. for a sops key. At least these shouldn't be there. I honestly also don't really understand the value for this change, so I don't really have motivation to review it.

Also: does this change satisfy the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)? I would like confirmation for that, thank you.

If someone would like to convince me why we want this in Nixpkgs, I'm happy to discuss. Still I (and I think the other people in the GitLab team too) don't want to maintain or fix this in the future.
