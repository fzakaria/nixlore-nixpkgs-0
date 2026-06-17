From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages: drop mesa dependencies
Date: Wed, 17 Jun 2026 17:41:11 +0000
Message-ID: <532710.c4733544550@nixpkgs.nixlore.dev>
In-Reply-To: <532710@nixpkgs.nixlore.dev>
References: <532710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532710#issuecomment-4733544550
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa is not even a library in a normal way, it's just a bunch of drivers to be picked up by external loader. Mesa itself provides no directly discoverable libraries.
