From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.9.1 -> 8.13.0
Date: Thu, 04 Jun 2026 14:07:40 +0000
Message-ID: <527734.r4428501862@nixpkgs.nixlore.dev>
In-Reply-To: <527734@nixpkgs.nixlore.dev>
References: <527734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527734#pullrequestreview-4428501862
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes Unicode 17 emojis look a bit funky but this is fine I guess.

https://github.com/user-attachments/assets/33611366-43f5-45cf-8a47-fad914c5591d

Built and tested on `x86_64-linux`, `aarch64-linux`. LGTM for both platforms.

---

Fails to build `webrtc` on `x86_64-darwin` with the same error as listed below. Applying the same patch fixed it for me:

https://github.com/NixOS/nixpkgs/blob/8e689a91c5b4e47b57dee488dd7e319cc704eb9d/pkgs/applications/networking/browsers/chromium/common.nix#L603-L611
