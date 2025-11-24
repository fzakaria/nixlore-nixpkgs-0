From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable more functionality on musl
Date: Mon, 24 Nov 2025 11:00:54 +0000
Message-ID: <461277.c3570163583@nixpkgs.nixlore.dev>
In-Reply-To: <461277@nixpkgs.nixlore.dev>
References: <461277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461277#issuecomment-3570163583
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two systemd-related musl fixes:
- oomd / user namespacing: https://github.com/NixOS/nixpkgs/pull/464534
- utmp: https://github.com/NixOS/nixpkgs/pull/464535

I didn't notice any other bad issues while testing systemd musl on my toy vm.
