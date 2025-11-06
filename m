From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: withSysupdate does not build systemd-pull, so systemd-sysupdate fails
Date: Thu, 06 Nov 2025 17:32:50 +0000
Message-ID: <459020.c3498523168@nixpkgs.nixlore.dev>
In-Reply-To: <459020@nixpkgs.nixlore.dev>
References: <459020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459020#issuecomment-3498523168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be an issue with upstream systemds' meson? if enabling sysupdate requires importd, maybe it should assert both features are enabled?
