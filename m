From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: disable preinstall when `declarativePlugins` is used
Date: Sun, 30 Nov 2025 17:52:35 +0000
Message-ID: <457671.r3521911009@nixpkgs.nixlore.dev>
In-Reply-To: <457671@nixpkgs.nixlore.dev>
References: <457671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457671#pullrequestreview-3521911009
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> is not exposed by this module, so no concern in this breaking custom configs as far as I can tell. Nor should upstream be trying to install things when we're supposed to be declarative

This is a freeform-module, so people could've set it by themselves. However, custom declarations always have a higher priority than option defaults, hence this case doesn't matter anyways.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
