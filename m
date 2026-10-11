From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: fix librespot patch
Date: Sun, 11 Oct 2026 17:06:18 +0000
Message-ID: <572850.r5484166820@nixpkgs.nixlore.dev>
In-Reply-To: <572850@nixpkgs.nixlore.dev>
References: <572850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572850#pullrequestreview-5484166820
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked that `providers/spotify/helpers.py` gets patched correctly this time.

PS: I'm not familiar with the patch machinery in nixpkgs, but perhaps when the patch is malformed it should throw an error? `git patch` for example failed to apply the broken patch when I tested it iirc

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572850 --tests`
Commit: `b69e583d48048f589e5912f5be2c1e04879290dc`

---
### `x86_64-linux`

  ✅ 1 test built:

- music-assistant.tests

  ✅ 1 package built:

- music-assistant

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
