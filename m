From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Sun, 17 Aug 2025 16:47:06 +0000
Message-ID: <429486.c3194501563@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3194501563
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, seems to be related. I just noticed that if I move the file somewhere else and open it with inkscape, everything works fine (after fixing recently-used.xbel).

Yes, this happens also with v1.4.2

> could you open an an issue upstream?

Isn't this what https://gitlab.com/inkscape/inbox/-/issues/12173 is?
