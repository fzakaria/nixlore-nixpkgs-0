From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk3: backport Wayland monitor cleanup
Date: Wed, 02 Dec 2026 14:42:54 +0000
Message-ID: <596651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596651
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Why

I am facing issues with processes crashing after a resume-from-suspend, and I believe this [upstream commit 692439ec](https://gitlab.gnome.org/GNOME/gtk/-/commit/692439ec8d41008f9d9726359013f44d8473ad7b) is the fix

GTK 3.24 did not have a release in 8 months, so there is little hope for a release including this fix. That's why embedding this patch will allow users to have this fix sooner

## Checks

- `gtk3` builds with the patch
- I cannot reproduce my issue anymore with this patch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596651
base-commit: a8b7e705bdda031ef8c582ddf7d41988c48bd0c6
