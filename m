From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Wed, 21 Jan 2026 22:12:20 +0000
Message-ID: <481815.c3781393994@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#issuecomment-3781393994
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@debtquity for context pretty much every update was breaking since stalwart was introduced as a module, without pinning any versions, it is pretty bad, but how it is. Currently users have to watch changelog and nixpkgs updates themselves and make necessary config changes and maintenance manually, for most of the things with regards to state stalwart applies automatic migrations now at least, so it mostly continues to work.
A stable release should be out this year, probably no need to change how releases are done at this point.
