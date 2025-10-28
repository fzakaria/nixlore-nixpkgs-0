From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 3.4.7 -> 3.5.2
Date: Tue, 28 Oct 2025 12:57:59 +0000
Message-ID: <447219.c3456353699@nixpkgs.nixlore.dev>
In-Reply-To: <447219@nixpkgs.nixlore.dev>
References: <447219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447219#issuecomment-3456353699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following warning appears multiple times during the nixos test. Not sure if this is worth doing anything about.

> Plugin name is 'ldap', but plugin directory is named 'discourse-ldap-auth'

Now 3.5.2 is out, another security release, but I think we should do that separately and ship this update.
