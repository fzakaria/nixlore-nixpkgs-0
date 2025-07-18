From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-gmessages: add goolm override
Date: Fri, 18 Jul 2025 20:48:41 +0000
Message-ID: <425622.c3090685821@nixpkgs.nixlore.dev>
In-Reply-To: <425622@nixpkgs.nixlore.dev>
References: <425622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425622#issuecomment-3090685821
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425622 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'`
Commit: `b99b5e51b67239b147b697bec0626d67cc98092a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mautrix-gmessages

I also tested `mautrix-gmessages.override { withGoolm = true; }`
