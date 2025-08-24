From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix python env
Date: Sun, 24 Aug 2025 10:31:25 +0000
Message-ID: <436425.c3218003566@nixpkgs.nixlore.dev>
In-Reply-To: <436425@nixpkgs.nixlore.dev>
References: <436425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436425#issuecomment-3218003566
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, this will eventually fix itself via https://gitlab.com/qemu-project/qemu/-/issues/3062 in 10.1.
I don't suppose it's too useful to pull in this patch early... although at that point we can revert the commit that added the distlib.
