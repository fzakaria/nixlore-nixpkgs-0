From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord, equibop: updates
Date: Sat, 02 Aug 2025 18:17:23 +0000
Message-ID: <428217.c3146652591@nixpkgs.nixlore.dev>
In-Reply-To: <428217@nixpkgs.nixlore.dev>
References: <428217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428217#issuecomment-3146652591
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: withSystemEquicord = true is broken on master

Oh I just realized by default it uses equibop's version, that's unfortunate :(
Probably same changes needs to be done to equibop, as discord with equicord works in https://github.com/NixOS/nixpkgs/pull/430391
