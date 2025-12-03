From: "aguirre-matteo" <aguirre-matteo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Wed, 03 Dec 2025 13:23:11 +0000
Message-ID: <435104.c3606838361@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3606838361
X-GitHub-Login: aguirre-matteo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a draft PR adding the Calibre module in Home-Manager. You can see it [here](https://github.com/nix-community/home-manager/pull/8269). I followed @ambroisie's design choice of placing the zip file on `$out/${pname}.zip`, so the module assumes such structure.
