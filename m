From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: disable automatic gain control
Date: Fri, 06 Feb 2026 05:26:07 +0000
Message-ID: <486833.c3858066616@nixpkgs.nixlore.dev>
In-Reply-To: <486833@nixpkgs.nixlore.dev>
References: <486833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486833#issuecomment-3858066616
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like that should just be the default then. Maintaining an override like this is just not really obvious and perhaps in the future we could unify all the Electron wrappers in Nixpkgs to add flags via `overrideAttrs`
