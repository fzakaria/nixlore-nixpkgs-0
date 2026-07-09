From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scenefx: split into scenefx_0_4 and scenefx_0_5, update mango and swayfx
Date: Thu, 09 Jul 2026 13:27:38 +0000
Message-ID: <539969.c4925514977@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969#issuecomment-4925514977
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see; I think for one the mango update should then be done in the same PR as well (as far as I see it that build would currently be broken as well).

As for packaging scenefx - I guess it could be done similarly to how wlroot goes about it? https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/wlroots/default.nix
