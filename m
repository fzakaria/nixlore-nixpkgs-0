From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: depends on insecure libsoup_2_4
Date: Tue, 29 Jul 2025 15:32:09 +0000
Message-ID: <429268.c3133051760@nixpkgs.nixlore.dev>
In-Reply-To: <429268@nixpkgs.nixlore.dev>
References: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3133051760
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok valid.

The current darktable depends on osm-gps-map (latest release 2021) which depends on the vulnerable libsoup yes.

I suggested using dev because they upgraded to libsoup 3 but haven't had a release since.
