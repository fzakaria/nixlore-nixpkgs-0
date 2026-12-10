From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 10 Dec 2026 10:45:36 +0000
Message-ID: <552103.c7583382784@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7583382784
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just like to chime in that I successfully migrated my `0.15` setup to `1.x` (through `0.16`) using this module. I encountered some minor paper-cuts, but nothing caused by this module itself.
The migration failed on the first attempt, because there was still leftover account data from declaratively configured accounts, which were since removed from the configuration. I had to manually delete them while still on `0.15` to go forward with the migration.
Overall, I'm really happy with the new setup and post-quantum crypto nearly everywhere. Thank you for the module!
