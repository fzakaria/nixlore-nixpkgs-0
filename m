From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headroom-ai, ast-grep-cli: init
Date: Fri, 02 Oct 2026 21:30:28 +0000
Message-ID: <529964.c5961783509@nixpkgs.nixlore.dev>
In-Reply-To: <529964@nixpkgs.nixlore.dev>
References: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964#issuecomment-5961783509
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and it would be cool to provide it as a service. It would be even nicer if it could be socket-activated, but I don't think Headroom itself supports that, so the options are systemd proxying but that doesn't work on Mac… Maybe I'll look into socket activation support once I get it to pass all the tests at least.
