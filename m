From: "mreichardt95" <mreichardt95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: Force awakened-poe-trade to use electron_43
Date: Mon, 23 Nov 2026 19:24:01 +0000
Message-ID: <591917.c7111549437@nixpkgs.nixlore.dev>
In-Reply-To: <591917@nixpkgs.nixlore.dev>
References: <591917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591917#issuecomment-7111549437
X-GitHub-Login: mreichardt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution!
I think https://github.com/NixOS/nixpkgs/pull/591813 would be a cleaner solution here. Because we just use the bundled electron, instead of pinning our own. 
Pinning electron_43 would fix the clipboard issue, but 43 still has the overlay input-passthrough regression from 41+ (see SnosMe/awakened-poe-trade#1659), and the pin will eventually go EOL/insecure and need bumping again.

If you could test #591813 on your setup, that would be very helpful.
