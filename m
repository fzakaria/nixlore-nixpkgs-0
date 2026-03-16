From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Mon, 16 Mar 2026 16:13:31 +0000
Message-ID: <499456.r3955056178@nixpkgs.nixlore.dev>
In-Reply-To: <499456@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#pullrequestreview-3955056178
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM (see my earlier review)
- Verified that all of `python3{12,13}Packages.telethon` and `mautrix-telegram` build on `x86_64-linux`
- Verified that the `mautrix-telegram` binary does _something_ on `x86_64-linux` (didn't configure anything + didn't test the NixOS module, there are no NixOS tests unfortunately)

Reviewed-by: thunze <thunze@users.noreply.github.com>
