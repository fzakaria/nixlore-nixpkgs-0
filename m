From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cups-pdf: fix settings type
Date: Sat, 30 Aug 2025 14:08:30 +0000
Message-ID: <438619.r3171055725@nixpkgs.nixlore.dev>
In-Reply-To: <438619@nixpkgs.nixlore.dev>
References: <438619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438619#pullrequestreview-3171055725
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I don't really understand the freeform system, from looking at https://github.com/NixOS/nixpkgs/blob/dfb2f12e899db4876308eba6d93455ab7da304cd/nixos/doc/manual/development/freeform-modules.section.md , you're right that there is an `attrsOf` missing here.

This works fine -- `nixosTests.cups-pdf` passes as is, as well as with the diff from https://github.com/NixOS/nixpkgs/issues/438459#issuecomment-3239158059 applied (tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/dfb2f12e899db4876308eba6d93455ab7da304cd)).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
