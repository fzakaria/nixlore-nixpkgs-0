From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat: 'An error occured while init the app'
Date: Fri, 04 Dec 2026 01:56:39 +0000
Message-ID: <597177.c7398404827@nixpkgs.nixlore.dev>
In-Reply-To: <597177@nixpkgs.nixlore.dev>
References: <597177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597177#issuecomment-7398404827
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay so it seems like the real error here is `Failed to load dynamic library 'libsqlcipher.so'`, which is... disappointing given the work that was done for this :( but also not surprising.

do you remember what version used to work (or alternatively what version of nixpkgs you used before the update)?
