From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: remove with lib from meta; hardcoded pname; misc
Date: Thu, 12 Mar 2026 14:45:11 +0000
Message-ID: <499258.c4047329097@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258#issuecomment-4047329097
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `with lib;` for meta attributes is hardly overusing or abusing it. i'd recommend rereading the very first issue you linked to...

> The nix.dev antipatterns guide warns against using `with` at the top of a Nix file - a reasonable suggestion, but does not mention anything about using `with` in the very predictable/standardised spot of only in `meta`.

as for updating src attributes, this feels better suited to a separate PR.
