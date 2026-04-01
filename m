From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.syncthing-folders: avoid IFD
Date: Wed, 01 Apr 2026 11:58:15 +0000
Message-ID: <505674.c4169572443@nixpkgs.nixlore.dev>
In-Reply-To: <505674@nixpkgs.nixlore.dev>
References: <505674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505674#issuecomment-4169572443
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm _slightly_ wary that committing private key files will set off a bunch of tedious security checks. I'm comfortable there's no meaningful security risk here – these keys are only used for ephemeral test VMs – but "you committed private keys" is the sort of thing some security scanners get upset about…
