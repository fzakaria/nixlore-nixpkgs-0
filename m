From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] secretive: 3.0.4 -> 4.0.0, add updateScript and maintainer
Date: Tue, 01 Dec 2026 18:09:46 +0000
Message-ID: <596199.c7320501873@nixpkgs.nixlore.dev>
In-Reply-To: <596199@nixpkgs.nixlore.dev>
References: <596199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596199#issuecomment-7320501873
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Secretive 4 raises the minimum macOS from 14.0 to 15.0 ([release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0)), while nixpkgs still supports macOS 14, so Sonoma users would get an app that no longer launches after updating. Per CONTRIBUTING.md that needs a Nixpkgs release note. Could you add an entry to the Backward Incompatibilities section of `doc/release-notes/rl-2705.section.md` (anywhere in the list, per the comment there), as a separate commit, e.g. `doc/release-notes: mention secretive 4.0.0 macOS 15 requirement`, and tick the release-notes box? Something like:

```md
- `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
```

I checked the new hash against the release zip and it matches; otherwise LGTM.
