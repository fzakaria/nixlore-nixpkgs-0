From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Mon, 20 Jul 2026 21:41:45 +0000
Message-ID: <543611.c5027564489@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5027564489
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you want to add mangohud, it's not required to wrap it for it to work, the user just has to install it.

As for gamemode, did it fix the error? If yes, keep it, if not, same as mangohud, no point in adding it.

Lutris for instance supports both, but they weren't added to the wrapper of Lutris. That makes me wonder if Lutris also got that same error message, and if it's fixable at all.
