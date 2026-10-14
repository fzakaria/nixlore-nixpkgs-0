From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.2.0-rc.2 -> 0.2.1-alpha.2
Date: Wed, 14 Oct 2026 13:59:58 +0000
Message-ID: <573598.c6170131521@nixpkgs.nixlore.dev>
In-Reply-To: <573598@nixpkgs.nixlore.dev>
References: <573598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573598#issuecomment-6170131521
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

The `--port 0` change was in response to the update bot failing (https://github.com/NixOS/nixpkgs/pull/573435). It's scoped to `passthru.tests`.

I wasn't able to repro the Firefox issue, although I do wonder whether we should be updating to alpha releases.
