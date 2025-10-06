From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Mon, 06 Oct 2025 13:54:52 +0000
Message-ID: <445176.c3371796968@nixpkgs.nixlore.dev>
In-Reply-To: <445176@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#issuecomment-3371796968
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda did what you asked. Let me know if this seems good to you.

> Are the options in `settings` exactly what's now going to be in `environment` or are they spelled differently? E.g. would it make sense to set `settings.WEBHOOK_URL`?

They do have differences. For example, `N8N_HIRING_BANNER_ENABLED` is `settings.hiringBanner.enabled`.
