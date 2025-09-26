From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 26 Sep 2025 09:46:31 +0000
Message-ID: <446197.c3337744885@nixpkgs.nixlore.dev>
In-Reply-To: <446197@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#issuecomment-3337744885
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `error: attribute 'gui' missing`

ohhhh right, the gui section of cfg.settings might not always exist, the assert should be fixed now
