From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Fri, 03 Jul 2026 15:49:05 +0000
Message-ID: <536719.r4626926610@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#pullrequestreview-4626926610
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Memories is still not available for nextcloud 34: https://github.com/pulsejet/memories/issues/1679

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536719 --additional-package nextcloud34Packages.apps --additional-package nextcloud34.tests --additional-package nextcloud33Packages.apps --additional-package nextcloud32.tests --additional-package nextcloud32Packages.apps --additional-package nextcloud33.tests`
Commit: `73819bd0bf9ab668aea3ab336bed0a75569c82f4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nextcloud34Packages.apps.memories

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 104 packages built:

- nextcloud32
- nextcloud32.tests.basic32
- nextcloud32.tests.with-declarative-redis-and-secrets32
- nextcloud32.tests.with-mail32
- nextcloud32.tests.with-mysql-and-memcached32
- nextcloud32.tests.with-objectstore32
- nextcloud32.tests.with-postgresql-and-redis32
- nextcloud32.tests.without-admin-user32
- nextcloud32Packages.apps.bookmarks (nextcloud33Packages.apps.bookmarks, nextcloud34Packages.apps.bookmarks)
- nextcloud32Packages.apps.calendar (nextcloud33Packages.apps.calendar, nextcloud34Packages.apps.calendar)
- nextcloud32Packages.apps.checksum
- nextcloud32Packages.apps.collectives (nextcloud33Packages.apps.collectives, nextcloud34Packages.apps.collectives)
- nextcloud32Packages.apps.contacts
- nextcloud32Packages.apps.cookbook (nextcloud33Packages.apps.cookbook, nextcloud34Packages.apps.cookbook)
- nextcloud32Packages.apps.cospend
- nextcloud32Packages.apps.dav_push (nextcloud33Packages.apps.dav_push, nextcloud34Packages.apps.dav_push)
- nextcloud32Packages.apps.deck
- nextcloud32Packages.apps.end_to_end_encryption
- nextcloud32Packages.apps.files_automatedtagging
- nextcloud32Packages.apps.files_linkeditor (nextcloud33Packages.apps.files_linkeditor, nextcloud34Packages.apps.files_linkeditor)
- nextcloud32Packages.apps.files_retention
- nextcloud32Packages.apps.forms (nextcloud33Packages.apps.forms, nextcloud34Packages.apps.forms)
- nextcloud32Packages.apps.gpoddersync (nextcloud33Packages.apps.gpoddersync, nextcloud34Packages.apps.gpoddersync)
- nextcloud32Packages.apps.groupfolders
- nextcloud32Packages.apps.guests (nextcloud33Packages.apps.guests, nextcloud34Packages.apps.guests)
- nextcloud32Packages.apps.hmr_enabler (nextcloud33Packages.apps.hmr_enabler, nextcloud34Packages.apps.hmr_enabler)
- nextcloud32Packages.apps.impersonate
- nextcloud32Packages.apps.integration_deepl (nextcloud33Packages.apps.integration_deepl, nextcloud34Packages.apps.integration_deepl)
- nextcloud32Packages.apps.integration_openai
- nextcloud32Packages.apps.integration_paperless
- nextcloud32Packages.apps.mail (nextcloud33Packages.apps.mail, nextcloud34Packages.apps.mail)
- nextcloud32Packages.apps.maps (nextcloud33Packages.apps.maps, nextcloud34Packages.apps.maps)
- nextcloud32Packages.apps.memories
- nextcloud32Packages.apps.music (nextcloud33Packages.apps.music, nextcloud34Packages.apps.music)
- nextcloud32Packages.apps.news (nextcloud33Packages.apps.news, nextcloud34Packages.apps.news)
- nextcloud32Packages.apps.nextpod (nextcloud33Packages.apps.nextpod, nextcloud34Packages.apps.nextpod)
- nextcloud32Packages.apps.notes
- nextcloud32Packages.apps.notify_push (nextcloud33Packages.apps.notify_push, nextcloud34Packages.apps.notify_push)
- nextcloud32Packages.apps.oidc (nextcloud33Packages.apps.oidc, nextcloud34Packages.apps.oidc)
- nextcloud32Packages.apps.oidc_login (nextcloud33Packages.apps.oidc_login)
- nextcloud32Packages.apps.onlyoffice
- nextcloud32Packages.apps.phonetrack (nextcloud33Packages.apps.phonetrack, nextcloud34Packages.apps.phonetrack)
- nextcloud32Packages.apps.polls (nextcloud33Packages.apps.polls, nextcloud34Packages.apps.polls)
- nextcloud32Packages.apps.previewgenerator (nextcloud33Packages.apps.previewgenerator, nextcloud34Packages.apps.previewgenerator)
- nextcloud32Packages.apps.qownnotesapi (nextcloud33Packages.apps.qownnotesapi, nextcloud34Packages.apps.qownnotesapi)
- nextcloud32Packages.apps.quota_warning (nextcloud33Packages.apps.quota_warning, nextcloud34Packages.apps.quota_warning)
- nextcloud32Packages.apps.recognize
- nextcloud32Packages.apps.registration (nextcloud33Packages.apps.registration, nextcloud34Packages.apps.registration)
- nextcloud32Packages.apps.repod (nextcloud33Packages.apps.repod, nextcloud34Packages.apps.repod)
- nextcloud32Packages.apps.richdocuments
- nextcloud32Packages.apps.sociallogin (nextcloud33Packages.apps.sociallogin, nextcloud34Packages.apps.sociallogin)
- nextcloud32Packages.apps.spreed
- nextcloud32Packages.apps.tables
- nextcloud32Packages.apps.tasks (nextcloud33Packages.apps.tasks, nextcloud34Packages.apps.tasks)
- nextcloud32Packages.apps.theming_customcss (nextcloud33Packages.apps.theming_customcss)
- nextcloud32Packages.apps.twofactor_admin (nextcloud33Packages.apps.twofactor_admin)
- nextcloud32Packages.apps.twofactor_webauthn (nextcloud33Packages.apps.twofactor_webauthn, nextcloud34Packages.apps.twofactor_webauthn)
- nextcloud32Packages.apps.unroundedcorners (nextcloud33Packages.apps.unroundedcorners)
- nextcloud32Packages.apps.uppush (nextcloud33Packages.apps.uppush, nextcloud34Packages.apps.uppush)
- nextcloud32Packages.apps.user_oidc (nextcloud33Packages.apps.user_oidc, nextcloud34Packages.apps.user_oidc)
- nextcloud32Packages.apps.user_saml (nextcloud33Packages.apps.user_saml, nextcloud34Packages.apps.user_saml)
- nextcloud32Packages.apps.whiteboard (nextcloud33Packages.apps.whiteboard, nextcloud34Packages.apps.whiteboard)
- nextcloud33
- nextcloud33.tests.basic33
- nextcloud33.tests.with-declarative-redis-and-secrets33
- nextcloud33.tests.with-mail33
- nextcloud33.tests.with-mysql-and-memcached33
- nextcloud33.tests.with-objectstore33
- nextcloud33.tests.with-postgresql-and-redis33
- nextcloud33.tests.without-admin-user33
- nextcloud33Packages.apps.checksum (nextcloud34Packages.apps.checksum)
- nextcloud33Packages.apps.contacts (nextcloud34Packages.apps.contacts)
- nextcloud33Packages.apps.cospend (nextcloud34Packages.apps.cospend)
- nextcloud33Packages.apps.deck
- nextcloud33Packages.apps.end_to_end_encryption (nextcloud34Packages.apps.end_to_end_encryption)
- nextcloud33Packages.apps.files_automatedtagging
- nextcloud33Packages.apps.files_retention
- nextcloud33Packages.apps.groupfolders
- nextcloud33Packages.apps.impersonate
- nextcloud33Packages.apps.integration_openai (nextcloud34Packages.apps.integration_openai)
- nextcloud33Packages.apps.integration_paperless (nextcloud34Packages.apps.integration_paperless)
- nextcloud33Packages.apps.memories
- nextcloud33Packages.apps.notes (nextcloud34Packages.apps.notes)
- nextcloud33Packages.apps.onlyoffice (nextcloud34Packages.apps.onlyoffice)
- nextcloud33Packages.apps.recognize
- nextcloud33Packages.apps.richdocuments
- nextcloud33Packages.apps.spreed
- nextcloud33Packages.apps.tables (nextcloud34Packages.apps.tables)
- nextcloud34
- nextcloud34.tests.basic34
- nextcloud34.tests.with-declarative-redis-and-secrets34
- nextcloud34.tests.with-mail34
- nextcloud34.tests.with-mysql-and-memcached34
- nextcloud34.tests.with-objectstore34
- nextcloud34.tests.with-postgresql-and-redis34
- nextcloud34.tests.without-admin-user34
- nextcloud34Packages.apps.deck
- nextcloud34Packages.apps.files_automatedtagging
- nextcloud34Packages.apps.files_retention
- nextcloud34Packages.apps.groupfolders
- nextcloud34Packages.apps.recognize
- nextcloud34Packages.apps.richdocuments
- nextcloud34Packages.apps.spreed
- nextcloud34Packages.apps.unroundedcorners

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
