From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mautrix-meta: 26.08 end of mode: instagram
Date: Fri, 24 Jul 2026 13:54:26 +0000
Message-ID: <545243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545243
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just an issue to warn mautrix-meta maintainers that on next mautrix-meta release there will probably be work to follow the new separation of mautrix-instagram from mautrix-meta see : https://github.com/mautrix/meta/releases/tag/v0.2607.0

> Existing bridges configured with mode: instagram can seamlessly switch to the new bridge by just replacing the binary (mautrix-meta → mautrix-instagram) or Docker image (still dock.mau.dev/mautrix/meta, but with an ig- prefix for the tag, e.g. :ig-latest or :ig-v26.07).
> The old bridge can still be used for Instagram, but only on this release. After this release, mautrix-meta can only be used for Messenger.
> More details can be found in the release post.

See https://mau.fi/blog/2026-07-mautrix-release/#new-instagram-bridge

@eyJhb @sumnerevans

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545243
