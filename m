From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: lack of redis module in nextcloud-occ
Date: Sun, 30 Aug 2026 12:36:55 +0000
Message-ID: <558003.c5468726236@nixpkgs.nixlore.dev>
In-Reply-To: <558003@nixpkgs.nixlore.dev>
References: <558003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558003#issuecomment-5468726236
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nextcloud-occ provided by the module enables the redis module for the PHP binary if you have redis enabled. The issue you are describing should not exist. It is very likely that whatever you are doing is invoking `php` from path manually, which is why your fix "works". I don't think there is anything for us to fix here, it's an upstream issue.

@Ma27 what do you think?
