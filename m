From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: fix build on darwin
Date: Tue, 22 Sep 2026 08:03:38 +0000
Message-ID: <565731.c5773125559@nixpkgs.nixlore.dev>
In-Reply-To: <565731@nixpkgs.nixlore.dev>
References: <565731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565731#issuecomment-5773125559
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised it doesn't break build upstream

EDIT: apperantly darwin just combines two directories into one on `git clone`, instead of explicitly failing/warning as Nix does
