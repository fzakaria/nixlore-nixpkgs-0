From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.43 -> 0.7.1
Date: Sat, 10 Jan 2026 15:41:37 +0000
Message-ID: <478751.c3733054442@nixpkgs.nixlore.dev>
In-Reply-To: <478751@nixpkgs.nixlore.dev>
References: <478751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478751#issuecomment-3733054442
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM, no python dependencies to add/remove ?

Confirmed no python dependencies add/remove in pyproject.toml. The only deletion diff in pyproject.toml is a deduplication of `pymilvus` (where 0.6.43 has both 2.6.4 and 2.6.5 defined in pyproject.toml). Thanks for the quick review!
