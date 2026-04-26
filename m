From: "borisiua" <borisiua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Sun, 26 Apr 2026 19:34:46 +0000
Message-ID: <474746.c4322835288@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4322835288
X-GitHub-Login: borisiua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sund3RRR thanks for the quick reply.
omg. nevermind. all works well from the box! we just needed to select AmneziaWG VERSION 2 in gui server configuration. for some reason, differently to other platforms, by importing the same way as i always did (with vpn key string, and also with conf files too) - it selects Amnezia LEGACY type. once we just switch it - everything works well, nothing else tuned from what i had before, so it worked even without fresh restarts and reboots, just switch.
