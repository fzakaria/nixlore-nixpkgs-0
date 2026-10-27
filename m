From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: fix cross compilation
Date: Tue, 27 Oct 2026 00:08:27 +0000
Message-ID: <579360.c6430353109@nixpkgs.nixlore.dev>
In-Reply-To: <579360@nixpkgs.nixlore.dev>
References: <579360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579360#issuecomment-6430353109
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's my bad, apologies. Thinking about it now maybe it's best to just use the command name since it'll be sourced from PATH and not inject the host-target command.
EDIT: Those are problems for later, this looks fine to me for now. Thank you!
