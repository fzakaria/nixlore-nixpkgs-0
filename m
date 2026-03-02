From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Mon, 02 Mar 2026 23:47:06 +0000
Message-ID: <495625.c3987690659@nixpkgs.nixlore.dev>
In-Reply-To: <495625@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#issuecomment-3987690659
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@enderfare I've cleaned up the history for you, so we can focus on merging this! I recommend looking at `git rebase` for future contribution, as it will help you rewriting the history :)

Here's a breakdown of my changes:
- Added `redistributable = true` in the polyFormShield license
- Used the conventional SRI-hash (`hash = "sha256-XXXX"`)
- Moved to `finalAttrs` which is a better approach to reference attribute from the derivation
- Remove the determine in description (`A `)

Lets get someone else review to move the pr forwards! You may also post it in [the pres already reviewed discourse thread](https://discourse.nixos.org/t/prs-already-reviewed/2617) if you dont get news in the next few days
