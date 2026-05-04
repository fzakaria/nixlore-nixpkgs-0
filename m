From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefly-iii{,-data-importer}: don't run as nginx group
Date: Mon, 04 May 2026 17:02:18 +0000
Message-ID: <514719.r4221896602@nixpkgs.nixlore.dev>
In-Reply-To: <514719@nixpkgs.nixlore.dev>
References: <514719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514719#pullrequestreview-4221896602
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine to me. I think I had originally written this because maybe some discussion had happened about making each php-fpm instance run as its own user at some point? I'm not sure if we want to go down that route or not, but the way the current implementation is structured, this should work well.

Reviewed-by: savyajha <savyajha@users.noreply.github.com>
