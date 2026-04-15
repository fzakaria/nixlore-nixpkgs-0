From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/plasma6: disable KWallet in live ISO to unblock Wi-Fi auth
Date: Wed, 15 Apr 2026 20:39:13 +0000
Message-ID: <508999.c4255303045@nixpkgs.nixlore.dev>
In-Reply-To: <508999@nixpkgs.nixlore.dev>
References: <508999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508999#issuecomment-4255303045
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so when plasma-nm goes through the Secret Service path to store a Wi-Fi PSK from the NetworkManager applet, the call blocks and the installer GUI hangs on "waiting for authorization".

I don't exactly understand why this would cause it to hang; shouldn't it cause kwallet to prompt to set up a wallet or something and then continue? I mean I agree that in principle a wallet in the ISO environment doesn't make much sense, but I'm just making sure we're solving the right problem here.
