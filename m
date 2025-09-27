From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: 1.542.1 -> 1.549.1
Date: Sat, 27 Sep 2025 13:25:22 +0000
Message-ID: <446523.c3341709589@nixpkgs.nixlore.dev>
In-Reply-To: <446523@nixpkgs.nixlore.dev>
References: <446523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446523#issuecomment-3341709589
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed manual end-to-end testing, is OK.

@happysalada Do you want to keep the auto-update mechanism enabled?
There are no end-to-end tests currently and I haven't had the motivation yet to figure out some good sanity-checks. I expect this takes 1-2 days of work to figure out.
There is the option to disable auto-updates (https://github.com/nix-community/nixpkgs-update/blob/main/doc/nixpkgs-maintainer-faq.md#disabling-package-updates) and use the updater-scripts for manual PRs only.

Windmill releases too often (basically every working day) for occasional contributors to track.
