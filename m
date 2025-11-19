From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is promtail under loki package?
Date: Wed, 19 Nov 2025 13:17:15 +0000
Message-ID: <462854.c3552653756@nixpkgs.nixlore.dev>
In-Reply-To: <462854@nixpkgs.nixlore.dev>
References: <462854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462854#issuecomment-3552653756
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok they're basically asking to complete this TODO:

https://github.com/NixOS/nixpkgs/blob/d6df00fc9e017a689990a4a9374009f2eb818404/pkgs/by-name/gr/grafana-loki/package.nix#L27-L28

Maybe in this case a multi-output package would make the most sense.
