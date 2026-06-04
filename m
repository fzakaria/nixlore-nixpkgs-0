From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 18:43:58 +0000
Message-ID: <527964.c4625114055@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625114055
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO this should be left up to the users (or solved via a service kinda module). You only need lxmf if you have auto-discovery enabled, `rnsd` is perfectly capable of running without it.

I don't agree, for the following reasons:

1. The Interface Auto Discovery (`discover_interface = Yes`) is not enabled by default, but it is quite convenient to have
2. Simply adding `lxmf` in the path doesn't fix the issue, it must be added in the python path.

I just found a better way to fix this, let me know if it would be acceptable for you.
