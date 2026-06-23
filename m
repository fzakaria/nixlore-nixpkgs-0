From: "moritz-hoelting" <moritz-hoelting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: enrolling into the console doesn't work
Date: Tue, 23 Jun 2026 20:37:59 +0000
Message-ID: <446764.c4783252576@nixpkgs.nixlore.dev>
In-Reply-To: <446764@nixpkgs.nixlore.dev>
References: <446764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446764#issuecomment-4783252576
X-GitHub-Login: moritz-hoelting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I am using this not correctly, but it seems that the suggestion of removing the following is not yet implemented:

> if [ ! -e "${cfg.settings.console.tokenFile}" ]; then

I have configured the tokenFile and the command in the condition does not run. Am I doing something wrong?
