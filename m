From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksnip-bin: init at v1.10.1
Date: Sat, 20 Dec 2025 04:11:49 +0000
Message-ID: <469093.c3677354904@nixpkgs.nixlore.dev>
In-Reply-To: <469093@nixpkgs.nixlore.dev>
References: <469093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469093#issuecomment-3677354904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing those kinds of double packages should really be an exception and should be avoided if possible. Sometimes it can't be avoided but we should really think twice before adding more of those.

Normally we don't notarize mac binaries and just compile things and install them.
