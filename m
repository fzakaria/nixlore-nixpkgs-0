From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: add patch to support 1024x1024 resolution
Date: Mon, 09 Mar 2026 22:20:15 +0000
Message-ID: <497432.c4027276532@nixpkgs.nixlore.dev>
In-Reply-To: <497432@nixpkgs.nixlore.dev>
References: <497432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497432#issuecomment-4027276532
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found the issue on my end: flatpak also exports the hicolor theme and that was loaded first. If this patch gets upstream that should be fixed.
