From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-bilibili-stream: 2.1.5 -> 2.1.6
Date: Wed, 21 Oct 2026 10:27:14 +0000
Message-ID: <576741.r5598303595@nixpkgs.nixlore.dev>
In-Reply-To: <576741@nixpkgs.nixlore.dev>
References: <576741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576741#pullrequestreview-5598303595
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

# Release Notes for bilibili-stream-for-obs

## [2.1.6] - 2026-10-21

### Improvements

- Network requests now run in the background, so the OBS UI no longer freezes (previously up to ~10s per request).
- Menu actions are greyed out while a request is in flight, preventing duplicate submissions.
- Exceptions in background tasks are caught and logged without affecting OBS.

### Fixes

- Start-stream failures no longer show a blank dialog; the error code is displayed when the error message is empty.
- Hardened start-stream response parsing to report errors explicitly.
- Category ids are parsed safely (no more `std::stoi` crash on malformed API data).
- Length check added when reading `Set-Cookie` headers (out-of-bounds read fixed).
- Corrected the macOS bundle id.

---

### AI assistance disclosure

This comment was drafted with accessibility assistance from an AI agent and reviewed by me.

Reviewed-by: Kihara777 <Kihara777@users.noreply.github.com>
