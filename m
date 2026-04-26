From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Sun, 26 Apr 2026 11:10:57 +0000
Message-ID: <511079.c4321886886@nixpkgs.nixlore.dev>
In-Reply-To: <511079@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#issuecomment-4321886886
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do note, for the application (or rather the core lapc tool) to work properly via MBIM, ModemManager needs to be temporarily stopped to release control of the modem.
> 
> I also successfully tested this (with qmi, not mbim, my memory was fuzzy).
> 
> I then got sidetracked by the discussion around Darwin support. Turns out lpac should be possible to make build, but that's definitely future PR material.

I got Darwin support to work, sent a PR at https://github.com/NixOS/nixpkgs/pull/513669, as well as one small fix upstream (https://github.com/creamlike1024/EasyLPAC/pull/62)
