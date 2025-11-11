From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 09:47:07 +0000
Message-ID: <460529.c3515921747@nixpkgs.nixlore.dev>
In-Reply-To: <460529@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#issuecomment-3515921747
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27

> Any reason to do this in config rather than reusing settings

TBH I didn't put much though into that part, so I'm happy to change it how you see fit.

> That way, we don't have to set most of these options

I would still like to define them, as it makes it easier to spot problems early.

> For the password we have two options:

I'm not sure I follow. Does this require changes besides moving from config to settings?
