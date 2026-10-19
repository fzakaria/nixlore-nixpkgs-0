From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 19 Oct 2026 01:04:32 +0000
Message-ID: <563730.c6257457766@nixpkgs.nixlore.dev>
In-Reply-To: <563730@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#issuecomment-6257457766
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your patience everyone, I've just done another pass on this and made the following changes:

- Cleaned up extraneous imports on `river-channel`
- Fixed the `mainProgram` key on `river-channel`
- Removed the `meta.platform` constraints on both pacakges
- Removed the `withNotify` flag on `rhine`
- Required dbus by default on `rhine`
- Added a comment on the `wayland-scanner` package in `buildInputs` noting that it should be left in `buildInputs` in order for the build to succeed.

I'll keep an eye on this PR to see if any other tests fail and go from there. I will note that I have built but not been able to properly test these packages since the latest round of changes. My personal Mesa/Vulkan implementation is currently broken since pulling from unstable and I've got to resolve that before I can be sure this new build works.

Stay tuned.
