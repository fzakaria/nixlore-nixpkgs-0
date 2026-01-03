From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: fix playwright chrome directory
Date: Sat, 03 Jan 2026 18:24:14 +0000
Message-ID: <476652.c3707258199@nixpkgs.nixlore.dev>
In-Reply-To: <476652@nixpkgs.nixlore.dev>
References: <476652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476652#issuecomment-3707258199
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not `chrome-linux*`?

Mostly because I didn't want to assume anything about the subdirectories in the chrome folder. If you think can never contain both we can use `chrome-linux*`, but this attrset selector had already been used like this in the playwright chrome derivation and so I decided to just adopt it here.
