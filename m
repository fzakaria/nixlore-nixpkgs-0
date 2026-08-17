From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Mon, 17 Aug 2026 23:40:52 +0000
Message-ID: <553735.c5321535789@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5321535789
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the motivation for all of this is just to keep people from forgetting the `example = false;` when updating the default, yeah? I think both the simplest and the most comprehensible way to do that would be to abstract out the update with `lib.defaultToTrue (lib.mkEnableOption "name")`. No `mkToggleOption`.
