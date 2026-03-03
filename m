From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: set RUN_CLANG_TIDY=OFF to unbreak darwin
Date: Tue, 03 Mar 2026 08:08:20 +0000
Message-ID: <496111.c3989387002@nixpkgs.nixlore.dev>
In-Reply-To: <496111@nixpkgs.nixlore.dev>
References: <496111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496111#issuecomment-3989387002
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so when building with clang, tidy is on path and thus tried.  And for some reason it blows up.  Either way, tidy on distro side doesn't make sense to me.
