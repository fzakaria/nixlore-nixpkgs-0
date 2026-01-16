From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ci labels: clearly mark what branch should target prs with label:10.rebuild-nixos-tests
Date: Fri, 16 Jan 2026 10:44:11 +0000
Message-ID: <480560.c3759399359@nixpkgs.nixlore.dev>
In-Reply-To: <480560@nixpkgs.nixlore.dev>
References: <480560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480560#issuecomment-3759399359
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, as a first-time contributor (https://github.com/NixOS/nixpkgs/pull/480389) I did not hover over the label, and while I did read CONTRIBUTING.md and the other READMEs, it was a lot of information – I did not remember the [relevant section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests). I now know to look up the meaning of each label that gets assigned to my PR.

It seems easy for the bot to detect when such a PR is in a "bad state". Keep a list of staging branches; when assigning the `10.rebuild-nixos-tests` label check if the PR points to a valid staging branch; if not, write a short comment on the PR.

Also, the label's wording of "staging branches" is unclear to me. The way [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests) refers to it – "a `staging`-branch or `staging-nixos`" – is much clearer.
