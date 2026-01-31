From: "XenGi" <XenGi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanboard: settings array is not applied
Date: Sat, 31 Jan 2026 13:26:42 +0000
Message-ID: <485617.c3828516020@nixpkgs.nixlore.dev>
In-Reply-To: <485617@nixpkgs.nixlore.dev>
References: <485617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485617#issuecomment-3828516020
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just dug into the Kanboard code. It seems the ENV should be enough.
- https://github.com/kanboard/kanboard/blob/v1.2.49/docker/etc/php84/php-fpm.d/env.conf#L16
- https://github.com/kanboard/kanboard/blob/v1.2.49/app/constants.php#L21
