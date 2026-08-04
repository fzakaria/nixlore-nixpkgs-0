From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nginxModules: upgrade to derivations
Date: Tue, 04 Aug 2026 20:45:46 +0000
Message-ID: <545717.c5184421280@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717#issuecomment-5184421280
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhh, I think `nginxModules.aliases` is an artifact because `aliases.nix` is located in the modules directory. Would moving it one level up fix your issue?

Yup! Works for me.
