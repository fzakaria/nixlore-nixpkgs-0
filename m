From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: Musicbrainz lookup always fails
Date: Tue, 30 Dec 2025 20:13:25 +0000
Message-ID: <475360.c3700420920@nixpkgs.nixlore.dev>
In-Reply-To: <475360@nixpkgs.nixlore.dev>
References: <475360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475360#issuecomment-3700420920
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff, it's clear that the musicbrainz functionality moved to a plugin, and enabling that plugin in my config restores the previous behavior.  Apologies for bothering people with this,
