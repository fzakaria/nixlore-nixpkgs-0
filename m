From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Thu, 06 Nov 2025 17:31:14 +0000
Message-ID: <459159.c3498513336@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3498513336
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dir -p failed for path /var/empty/.config/matplotlib: [Errno 1] Operation not permitted: '/var/empty/.config'

That's normal and not a concern: https://github.com/immich-app/immich/issues/3821

> Also I read, that when I omit the option `services.immich.settings` I can use the UI for configuration. Maybe this is not valid for machine-learning?

That's fine. Machine learning configuration is no different.

> The other options I configured via UI. I'm using thie CLIP-Model `XLM-Roberta-Large-Vit-B-16Plus` and `antelopev2`.

I suspect this to be causing your issue bu I don't know. Doesn't seem to be related to NixOS.
