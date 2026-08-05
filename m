From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] staging-next-26.05 iteration 4 - 2026-08-02
Date: Wed, 05 Aug 2026 17:09:39 +0000
Message-ID: <548333.c5194892448@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333#issuecomment-5194892448
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit from PR #549593 should also fix this. An additional issue to this branch is whether it's acceptable to do an upgrade that is both major and to a release candidate in a backport. (The fix is upgrading tpm2-pytss from 2.3.0 -> 3.0.0rc1.)
