From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.11.0 -> 3.12.0
Date: Wed, 04 Nov 2026 20:05:03 +0000
Message-ID: <583305.c6640824808@nixpkgs.nixlore.dev>
In-Reply-To: <583305@nixpkgs.nixlore.dev>
References: <583305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583305#issuecomment-6640824808
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583305`
Commit: `6ace99599bcc89cedd3aac012a4e72625c75e750`

---
### `x86_64-linux`

  ✅ 1 package built:

- wealthfolio-server

Ran successfully and confirmed UI worked and showed v3.12.0. No hash changes on `frontend.nix` this time.

> [!NOTE]
> I started looking into editing the module regarding the changes that will be introduced for NixOS 27.05 (as discussed with @RossSmyth [here](https://github.com/NixOS/nixpkgs/pull/581018)) but it looks like I still have a few days/weeks before the merge into master.
I figured it would be best to merge that update in the meantime so that the app gets the new version before any build needs to be edited.
