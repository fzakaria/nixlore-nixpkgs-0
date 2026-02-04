From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud32: notify_push broken with sqlite
Date: Wed, 04 Feb 2026 00:20:43 +0000
Message-ID: <476262.c3844513251@nixpkgs.nixlore.dev>
In-Reply-To: <476262@nixpkgs.nixlore.dev>
References: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3844513251
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @provokateurin where do you get it from, that sqlite is not meant to be used at all?

Looking at the official documentation https://docs.nextcloud.com/server/33/admin_manual/installation/system_requirements.html#server it says that other DBs are prefered - but there is no mention that this is unsupported. It says its supported for minimal instances - not testing only.

The assert does not solve the underlying issue - why not fix it?

Just reference "sqlite://${services.nextcloud.datadir}/nextcloud.db" if sqlite is used?

The assert will not solve the problem but instead kill my fix.
