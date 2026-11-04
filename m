From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psqlodbc: enable structuredAttrs
Date: Wed, 04 Nov 2026 18:04:57 +0000
Message-ID: <583201.c6638179199@nixpkgs.nixlore.dev>
In-Reply-To: <583201@nixpkgs.nixlore.dev>
References: <583201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583201#issuecomment-6638179199
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I get the idea of such a change. Shouldn't Nixpkgs just flip the default eventually? What's the point of setting this for every single package manually?

I mean, we have a config option for Nixpkgs to change building with one or the other. One should really only set this in a package, when a package can **not** be build with both of them - only in that case the value in the package should override the value taken from the configuration...
