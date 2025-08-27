From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 04:26:02 +0000
Message-ID: <437376.c3226694301@nixpkgs.nixlore.dev>
In-Reply-To: <437376@nixpkgs.nixlore.dev>
References: <437376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437376#issuecomment-3226694301
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is rebuilding 1k+ packages that depend on the remaining spidermonkey releases, probably from dropping `postPatch = optionalString` or `broken =` since an unset attr is different from an empty or null attr?
