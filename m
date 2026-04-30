From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Thu, 30 Apr 2026 20:09:47 +0000
Message-ID: <467398.c4355809502@nixpkgs.nixlore.dev>
In-Reply-To: <467398@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#issuecomment-4355809502
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we can inherit the language packs option from Firefox as Librewolf requires their language packs to be patched with their additional translations. They created a patch so the official language packs will automatically be removed due to them causing issues with the permission system. Also see #509190 for more context.

Done, now we can only set the languagepack for firefox.

This also provids a way of showing how to add options to one variant only.
