From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openssh: 10.0p2 -> 10.1p1
Date: Mon, 20 Oct 2025 09:43:41 +0000
Message-ID: <449083.c3421279774@nixpkgs.nixlore.dev>
In-Reply-To: <449083@nixpkgs.nixlore.dev>
References: <449083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449083#issuecomment-3421279774
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `opensshTest` which is different from `nixosTests.openssh` (!) and currently it's also a channel blocker.  See https://github.com/NixOS/nixpkgs/issues/453782
