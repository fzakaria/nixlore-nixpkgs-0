From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 19:28:56 +0000
Message-ID: <487363.c3873454306@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3873454306
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(In fact, by the same logic, there's probably a reasonable argument to just *remove* the external abc-verifier package because it is pretty much only ever used for other programs internally in this way; me adding it originally was likely a mistake. The only reason I can think you'd want it is to test upstream abc against one a tool uses, but this is not particularly common, IME.)
