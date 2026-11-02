From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: allow configuration of bitness of loaded extest
Date: Mon, 02 Nov 2026 09:53:19 +0000
Message-ID: <520162.c6574144013@nixpkgs.nixlore.dev>
In-Reply-To: <520162@nixpkgs.nixlore.dev>
References: <520162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520162#issuecomment-6574144013
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep! And stuff in Beta tends to make it's way to Stable relatively quick, hence my comment on it being about to come to a head. The RT3 client works with extest so long as extest is compiled 64 bit.

Perhaps it would be best to wait for it to be merged to stable and then at that time convert extest to 64 bit only as the 32 bit build will no longer be needed?
