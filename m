From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lomiri.gsettings-qt: Migrate from top-level gsettings-qt, 0.2 -> 1.1.0
Date: Sat, 13 Dec 2025 18:46:11 +0000
Message-ID: <467786.c3649702038@nixpkgs.nixlore.dev>
In-Reply-To: <467786@nixpkgs.nixlore.dev>
References: <467786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467786#issuecomment-3649702038
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything builds on my end, but the Lomiri VM tests fail. [Our GSettings override](https://github.com/NixOS/nixpkgs/blob/f5ea6be9bf3f6774d76d867512d765efb0e1e728/nixos/modules/services/desktop-managers/lomiri.nix#L52-L66) doesn't seem to get recognised anymore. Digging into why…

Dug up some details, [dropped a comment upstream](https://gitlab.com/ubports/development/core/gsettings-qt/-/merge_requests/7#note_2952471601), added a temporary(?) fix for now.

@ofborg test lomiri
