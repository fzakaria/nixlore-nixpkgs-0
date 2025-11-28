From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdktf-cli: disable versionCheckHook on darwin
Date: Fri, 28 Nov 2025 14:30:20 +0000
Message-ID: <465947.c3589544912@nixpkgs.nixlore.dev>
In-Reply-To: <465947@nixpkgs.nixlore.dev>
References: <465947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465947#issuecomment-3589544912
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I still get the same error with your changes here.

By the way, we are already working around a similar thing by setting a variable here: https://github.com/NixOS/nixpkgs/blob/03c8ce63a1bf4b0f62dd9671480eea165d8f857e/pkgs/by-name/cd/cdktf-cli/package.nix#L86-L87 is it worth creating a writable home directory for that as well, or just leave it as it is?
