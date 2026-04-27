From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: fix incorrect changelogs
Date: Mon, 27 Apr 2026 18:40:26 +0000
Message-ID: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After identifying several 404 `meta.changelog` urls, I decided to write a script that will test all changelog urls in Nixpkgs. This was inspired by @doronbehar comments in https://github.com/NixOS/nixpkgs/pull/512551.

All of the packages with the 404 `meta.changelog` URLs are listed below, with corresponding maintainers pinged.

Please don't reply to this issue directly, unless you have a substantial thing to comment on the process taken by this script.

[You can find the source here (gist)](https://gist.github.com/Sigmanificient/8840d5a6ff96bbca1d2d95a2f3eba2a4/)

The next step after fixing all of these, will be to write a CI check that will verify that `meta.{homepage,changelog}` URLs of modified packages are not 404.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514132
