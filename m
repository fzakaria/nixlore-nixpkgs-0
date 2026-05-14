From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: 0.8.2 -> 0.9.5
Date: Thu, 14 May 2026 21:56:10 +0000
Message-ID: <515244.c4455055238@nixpkgs.nixlore.dev>
In-Reply-To: <515244@nixpkgs.nixlore.dev>
References: <515244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515244#issuecomment-4455055238
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be caused by the `reroute` from the trick to forward e-mails to other servers https://maddy.email/tutorials/alias-to-remote/

I pushed a reproducer here: https://github.com/Flakebi/nixpkgs/commit/b7310b837c3386ff279485b94650f13ecaa6c325

(Ignore that the modified test fails with older maddy as well, that’s because I minimized the config and maddy rejects the mail.)

FWIW, I’m fine with this update going in anyway. Maddy is fine to build, I’ll just downgrade locally.
