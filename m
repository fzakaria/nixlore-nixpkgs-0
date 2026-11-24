From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl{,_4_2,_4_3}: back-apply security patch
Date: Tue, 24 Nov 2026 08:27:33 +0000
Message-ID: <592173.c7126159400@nixpkgs.nixlore.dev>
In-Reply-To: <592173@nixpkgs.nixlore.dev>
References: <592173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592173#issuecomment-7126159400
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the rebuild amount seems OK to target `staging-nixos-26.05`, if you'd like to get it into channels faster than via `staging-26.05` (which may take a couple weeks).  EDIT: splitting these two might help further, as changes to the non-default version can probably go to `release-26.05` directly.
