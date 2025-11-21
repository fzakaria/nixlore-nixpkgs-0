From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Fri, 21 Nov 2025 13:44:23 +0000
Message-ID: <460529.c3563090067@nixpkgs.nixlore.dev>
In-Reply-To: <460529@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#issuecomment-3563090067
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it does, while looking into this I found it doesn't even check the config and just blindly sends emails (and the errors are hidden away until nextcloud/server#56090)

OK, in that case we're good.
I'd kinda hope that we'd end up with an explicit enable/disable flag though that ignores the rest of the settings, this seems kinda odd currently.
