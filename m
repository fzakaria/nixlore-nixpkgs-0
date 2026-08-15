From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprojector: 3.1.0 -> 3.4.8 and unreadable text fix
Date: Sat, 15 Aug 2026 13:03:48 +0000
Message-ID: <451953.c5302353643@nixpkgs.nixlore.dev>
In-Reply-To: <451953@nixpkgs.nixlore.dev>
References: <451953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451953#issuecomment-5302353643
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it that the JVM sets a lower memory limit without this option?

I think it would use up to 1/4 of system RAM by default. I don't really see a reason to explicitly set min./max. memory here..
