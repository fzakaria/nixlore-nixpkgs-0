From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbao: 2.6.2 -> 2.7.0, openbaoPlugins: init, nixos/openbao: add plugins option
Date: Sun, 13 Sep 2026 23:22:46 +0000
Message-ID: <562994.c5656979690@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994#issuecomment-5656979690
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fairly uncommon to add the warning/throw for an arg removal for package, especially when the withHsm was essentially `true` by default already, only people getting the warning would be people disabling the HSM, which is whatever imo
