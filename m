From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: crowdsec-update-hub can't restart crowdsec
Date: Fri, 06 Nov 2026 10:06:20 +0000
Message-ID: <473707.c6682327611@nixpkgs.nixlore.dev>
In-Reply-To: <473707@nixpkgs.nixlore.dev>
References: <473707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473707#issuecomment-6682327611
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However this task needs about 80MB of RAM (this can lead into trouble with a machine with 128MB RAM).

I don't know how to reduce this from my side :(
Maybe if that helps you: You can try set the max amount of RAM a service can use. See `systemd.resource-control` for this.
