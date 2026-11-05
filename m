From: "Naved124" <Naved124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] galmuri: init at 2.40.4
Date: Thu, 05 Nov 2026 09:06:55 +0000
Message-ID: <583472.r5782294287@nixpkgs.nixlore.dev>
In-Reply-To: <583472@nixpkgs.nixlore.dev>
References: <583472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583472#pullrequestreview-5782294287
X-GitHub-Login: Naved124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and checked locally: 18 TTF, 9 BDF, 9 WOFF2 + license installed, all TTFs picked up by `fc-scan` with correct family/style names. LGTM.

Optional: `passthru.updateScript = nix-update-script { };` for future bumps.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583472`
Commit: `d2ebdc05916a8235019aa6fca1401356bd0993db`

---
### `x86_64-linux`

  ✅ 1 package built:

- galmuri

Reviewed-by: Naved124 <Naved124@users.noreply.github.com>
