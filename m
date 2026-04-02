From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make `warnOnInstantiate` recurse into `overrideAttrs` result
Date: Thu, 02 Apr 2026 00:57:52 +0000
Message-ID: <488797.c4173889007@nixpkgs.nixlore.dev>
In-Reply-To: <488797@nixpkgs.nixlore.dev>
References: <488797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488797#issuecomment-4173889007
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you intend for this to be backported?

I've no idea if the same problem happens on 25.11 – given the vimPlugins change doesn't appear to have been backported, and 26.05 will be out relatively soon, I don't think it's worth it. Happy to defer to you though.
