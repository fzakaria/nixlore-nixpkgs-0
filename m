From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix btctl noninteractive regression
Date: Mon, 04 May 2026 16:08:43 +0000
Message-ID: <513361.r4221592903@nixpkgs.nixlore.dev>
In-Reply-To: <513361@nixpkgs.nixlore.dev>
References: <513361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513361#pullrequestreview-4221592903
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not just scripts but also a lot of bluetooth related utilities like `blueman` are broken without this patch so this is probably a major regression (bigger than I thought initially). Is this going to reach the release soon enough if we merge it into `staging` since it usually takes about a month or more to go through or is it fine being like that because of the beta phase and so on?

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
