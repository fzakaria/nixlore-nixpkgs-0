From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Sat, 26 Sep 2026 12:43:59 +0000
Message-ID: <536923.r5325875078@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#pullrequestreview-5325875078
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Radvendii , thanks for all recent updates.

My biggest concern is still configuration options design which looks to me little bit confusing in the current state.

I still suggest to move `updates` submodule to `maps` and have similar `updates` submodule in `importanceData`.

In this case it would be clear the we want to import two different datasets and both of them can be regularly updated.

Does it make a sense ?
