From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improvements to switch inhibitors
Date: Tue, 06 Jan 2026 22:37:55 +0000
Message-ID: <477561.r3632754256@nixpkgs.nixlore.dev>
In-Reply-To: <477561@nixpkgs.nixlore.dev>
References: <477561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477561#pullrequestreview-3632754256
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, switch seems to work from system booted with non-empty `inhibitors` list to empty one.

The only potential issue I see is that current `length` condition only skips:
"non-empty" -> "empty"
Condition from "none" hashes implied to also skip:
"empty" -> "non-empty"
(whether it was intended or not)

Reviewed-by: ghpzin <ghpzin@users.noreply.github.com>
