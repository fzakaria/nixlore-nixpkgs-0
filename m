From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 12:05:22 +0000
Message-ID: <589544.rc4613616993@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4612209105@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4612209105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613616993
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x-/x-wr-timezone/package.nix b/pkgs/by-name/x-/x-wr-timezone/package.nix

> Why would this need a top-level package?

I'm a bit confused. The package is both a module and an application, but we're only exposing the former while users may also want to [use the latter](https://github.com/pycalendar/x-wr-timezone#command-line-usage). And [this is how it's done for python packages](https://github.com/NixOS/nixpkgs/blob/014542cb60a669d6fb4cdeb7a9a36671b0961ca6/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function).

>  If you really think it's useful, please don't add mainProgram in the same commit

I thought this would be better as a separation of concerns, but okay.
Where would you rather have it added? as its own commit?
