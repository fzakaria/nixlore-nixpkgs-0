From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: veloren: nixos assets path doesn't work when launched via $PATH / bare name
Date: Fri, 26 Sep 2025 08:17:20 +0000
Message-ID: <446235.c3337309571@nixpkgs.nixlore.dev>
In-Reply-To: <446235@nixpkgs.nixlore.dev>
References: <446235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446235#issuecomment-3337309571
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was trying to run Veloren in a system closure by just typing veloren-voxygen..

Uhm, I looks like I have never tested this, quite embarassing.

Alternatively we can simply hardcode the path using an `@out@` placeholder and `substituteAll`.
