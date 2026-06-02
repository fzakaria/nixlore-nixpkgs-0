From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.goodwe: init at 0.9.9.30
Date: Tue, 02 Jun 2026 17:49:59 +0000
Message-ID: <526973.rc3343297465@nixpkgs.nixlore.dev>
In-Reply-To: <526973.patch.434dee03acb0@nixpkgs.nixlore.dev>
References: <526973@nixpkgs.nixlore.dev> <526973.patch.434dee03acb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526973#discussion_r3343297465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/goodwe/package.nix b/pkgs/servers/home-assistant/custom-components/goodwe/package.nix

Sorry, one more thing:

> The attribute name must reflect the domain as seen in the `manifest.json`, which in turn will match the python module name below in the `custom_components/` directory.

So the directory should be called `goodwe` rather than `goodwe-inverter`.
