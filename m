From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: additional CLI Flags, added license config
Date: Mon, 23 Feb 2026 09:26:14 +0000
Message-ID: <493135.c3943584418@nixpkgs.nixlore.dev>
In-Reply-To: <493135@nixpkgs.nixlore.dev>
References: <493135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493135#issuecomment-3943584418
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, my only concern is `--i-accept-the-license-agreement`. It should be up to the user to accept the license and not implicit 
example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/license.nix#L6
