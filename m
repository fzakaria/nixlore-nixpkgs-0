From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gp{auth,client}: 2.5.1 -> 2.5.4
Date: Thu, 04 Jun 2026 00:45:03 +0000
Message-ID: <527790.c4617935002@nixpkgs.nixlore.dev>
In-Reply-To: <527790@nixpkgs.nixlore.dev>
References: <527790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527790#issuecomment-4617935002
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This build seems to have a auth regression (asks to go through sign on twice): https://github.com/yuezk/GlobalProtect-openconnect/issues/606 so I'm holding it as draft until upstream finds the root cause.~~

This issue can be reproduced with older version of the client, which points to a recent server upgrade that affected `gpclient` authN path. So we can proceed with the bump without waiting for an upstream fix.
