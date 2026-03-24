From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Tue, 24 Mar 2026 15:21:39 +0000
Message-ID: <431117.c4119146378@nixpkgs.nixlore.dev>
In-Reply-To: <431117@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117#issuecomment-4119146378
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be worth to make `winetricks` depends on specific wine, and just hardwire both variables with makeWrapper?
