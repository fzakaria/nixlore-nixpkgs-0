From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch Emacs MELPA packages from "MELPA" and "Melpa Stable" to the new "MELPA Snapshots" and "MELPA Releases"
Date: Tue, 06 Oct 2026 10:49:25 +0000
Message-ID: <570836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570836
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[package-build][1] v5 uses better version number for snapshot (-devel) versions:

- old version format: `YYYYMMDD.HHMM`
- new version format: `RELEASE.0.YYYYMMDD.COUNT`

It is used in the experimental [MELPA Snapshots][2].  It will become non-experimental and replace "MELPA" on about 2027-07-03.

We have to switch Emacs MELPA packages from "MELPA" and "Melpa Stable" to the new "MELPA Snapshots" and "MELPA Releases" before that.

See this [blog] for more info.

[1]: https://github.com/melpa/package-build/
[blog]: https://emacsair.me/2026/07/03/melpa-channels/
[2]: https://snapshots.melpa.org/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570836
