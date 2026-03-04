From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprland: split withSystemd into withSystemd & withUWSM
Date: Wed, 04 Mar 2026 18:45:52 +0000
Message-ID: <496640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496640
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently the hyprland package doesn't offer a way to specifically turn off the uwsm session.
When uwsm isn't enabled on the system, this causes a session, that doesn't work, to be present in the session list (and in the case of #355912, selected as default).

## Proposal

Split `withSystemd` into `withSystemd` and `withUWSM`.
The NixOS module should also be updated accordingly.

cc @khaneliman @johnrtitor @NotAShelf @donovanglover @fufexan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496640
