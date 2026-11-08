From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.11.0 -> 3.12.0
Date: Sun, 08 Nov 2026 06:52:15 +0000
Message-ID: <583305.c6718434053@nixpkgs.nixlore.dev>
In-Reply-To: <583305@nixpkgs.nixlore.dev>
References: <583305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583305#issuecomment-6718434053
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it is linked to the merge of staging next.
Added required libraries and confirmed it worked after rebasing on top of nixpkgs.
Added @RossSmyth as reviewer following their message [here](https://github.com/NixOS/nixpkgs/pull/581018#issuecomment-6531924078).
> [!NOTE]
> The following libraries were needed: `aws-lc`, `sqlcipher`, `zstd`.
> `sqlite` was not needed due to having to add `sqlcipher`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `507890abf022d92611ee9736bdb8267fbb5034fb`

---
### `x86_64-linux`

  ✅ 1 package built:

- wealthfolio-server
