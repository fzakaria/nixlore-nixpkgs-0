From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Mon, 20 Apr 2026 09:23:58 +0000
Message-ID: <511079.c4279376068@nixpkgs.nixlore.dev>
In-Reply-To: <511079@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#issuecomment-4279376068
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do note, for the application (or rather the core lapc tool) to work properly via MBIM, ModemManager needs to be temporarily stopped to release control of the modem.

I also successfully tested this (with qmi, not mbim, my memory was fuzzy).

I then got sidetracked by the discussion around Darwin support. Turns out lpac should be possible to make build, but that's definitely future PR material.
