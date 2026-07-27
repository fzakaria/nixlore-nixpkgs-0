From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Mon, 27 Jul 2026 11:29:27 +0000
Message-ID: <504200.c5090743125@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5090743125
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled across another feature I would like to use: plugins. Would it be possible to deploy those via some option like `services.bulwark.plugins`? With the current `ADMIN_CONFIG_READONLY=true` plugins cannot be installed (correct me if I'm wrong).

Both plugins from the [marketplace](https://extensions.bulwarkmail.org/plugins) and custom ones (which I'm more interested in) are supported, they can normally be added via the WebUI ("+" in the sidbar).
