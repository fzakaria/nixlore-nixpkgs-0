From: "taotien" <taotien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Thu, 23 Apr 2026 20:39:07 +0000
Message-ID: <442904.c4307867573@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-4307867573
X-GitHub-Login: taotien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can change this to a regex, and match with `/nix/store/.+<program-name>.+/bin/<program-name>` or something like that. But you have to do this manually. Of course anyone can then build a derivation that pretends to be any of these programs and then get their firewall rules.

How likely is this to be an attack vector though? And where is the configuration stored? I could see a settings module that populates it automatically with the right path every rebuild.
