From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] gnutls: 3.8.12 -> 3.8.13
Date: Mon, 04 May 2026 09:05:01 +0000
Message-ID: <516386.c4369610326@nixpkgs.nixlore.dev>
In-Reply-To: <516386@nixpkgs.nixlore.dev>
References: <516386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516386#issuecomment-4369610326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, I see.  Addition of some patch was not backported and now we backport a change which drops the patch again.  I guess it's appropriate to need a manual check in that case.
