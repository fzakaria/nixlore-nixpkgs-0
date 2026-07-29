From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Rails security issue GHSA-xr9x-r78c-5hrm
Date: Wed, 29 Jul 2026 16:45:14 +0000
Message-ID: <547144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547144
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/rails/rails/security/advisories/GHSA-xr9x-r78c-5hrm for more details, these packages are only potentially affected if they do not accept untrusted input images, does not use `libvips` for its rails activestorage image processing, or a few other conditions mentioned in the security advisory.

Affected packages:
- [x] redmine ( @aanderse @felixsinger @megheaiulian )
  * https://github.com/NixOS/nixpkgs/pull/547850
  * https://github.com/NixOS/nixpkgs/pull/547857
- [x] sure ( @74k1 @pjrm )
  - upstream: https://github.com/we-promise/sure/pull/2849
  - unstable: https://github.com/NixOS/nixpkgs/pull/547318
- [x] pghero ( @tie )
- [x] gitlab ( @NixOS/gitlab )
- [x] mastodon ( @happy-river @erictapen @Izorkin )
  - upstream: https://github.com/mastodon/mastodon/pull/39992
  - unstable: https://github.com/NixOS/nixpkgs/pull/547199
  - stable: https://github.com/NixOS/nixpkgs/pull/547370
- [x] dawarich (@diogotcorreia @hesiod )
  - #546764 
- [x] docuseal ( @Stunkymonkey )
  - [x] unstable: #552312
  - [x] nixos-26.05: #555315
- [x] zammad ( @Radvendii @NetaliDev @meenzen )
  - #549169

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547144
