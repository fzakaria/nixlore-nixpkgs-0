From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mautrix-whatsapp: legacy config fails to migrate
Date: Wed, 17 Dec 2025 20:58:12 +0000
Message-ID: <450210.c3667132444@nixpkgs.nixlore.dev>
In-Reply-To: <450210@nixpkgs.nixlore.dev>
References: <450210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450210#issuecomment-3667132444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question: Is it intended that the modules generates a json config within the config.yaml?

Disclaimer, I'm not using the module, but a different way of deploying. Did you update your configuration accordingly? After all, this module uses a freeform option.

Also, JSON is a subset of YAML, so having json per se isn't a problem.
