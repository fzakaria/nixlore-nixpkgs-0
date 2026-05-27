From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: fix timeout on Darwin
Date: Wed, 27 May 2026 12:51:22 +0000
Message-ID: <519195.c4554645154@nixpkgs.nixlore.dev>
In-Reply-To: <519195@nixpkgs.nixlore.dev>
References: <519195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519195#issuecomment-4554645154
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues in some depending packages shouldn't block this, as it's much better than not finishing a mesa build.  (and they're most likely unrelated mesa's changes since 26.0.x when this built)
