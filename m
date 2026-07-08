From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltspice: fails to startup, module not found for forward 'cryptbase.SystemFunction036'
Date: Wed, 08 Jul 2026 14:24:14 +0000
Message-ID: <539593.c4915815361@nixpkgs.nixlore.dev>
In-Reply-To: <539593@nixpkgs.nixlore.dev>
References: <539593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539593#issuecomment-4915815361
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue with upgrading to a new LTspice version. if you delete `~/.local/share/ltspice` (the wine prefix for it) it works again
