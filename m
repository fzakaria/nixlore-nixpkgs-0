From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: fix build failure with wrapper
Date: Mon, 01 Jun 2026 00:08:13 +0000
Message-ID: <525720.c4588644664@nixpkgs.nixlore.dev>
In-Reply-To: <525720@nixpkgs.nixlore.dev>
References: <525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525720#issuecomment-4588644664
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woffs `thunderbird-bin` is fixed here https://github.com/NixOS/nixpkgs/pull/525433 (https://github.com/NixOS/nixpkgs/pull/525433/changes/0820f8c4f8673c16c8959949ff84d852291d4a6f)

Setting `libName` might be better than creating an empty directory if we can.
