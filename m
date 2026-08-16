From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeSetupHook: use explicit substitution and enable structuredAttrs
Date: Sun, 16 Aug 2026 04:49:09 +0000
Message-ID: <552708.r4945420561@nixpkgs.nixlore.dev>
In-Reply-To: <552708@nixpkgs.nixlore.dev>
References: <552708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552708#pullrequestreview-4945420561
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. As I said earlier in this PR, we don't have in Nixpkgs any `makeSetupHook` usages with implicit substitutions that are grabbed from the environment, and skimming over `makeSetupHook` usages in GitHub's global search doesn't show any such usages. Hence this should be safe to go IMO. I will recommend putting a release note entry, just in case.
