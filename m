From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: 100% cpu usage after upgrading to 49.1 from 25.11-beta
Date: Sun, 30 Nov 2025 14:22:42 +0000
Message-ID: <466548.c3592596115@nixpkgs.nixlore.dev>
In-Reply-To: <466548@nixpkgs.nixlore.dev>
References: <466548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466548#issuecomment-3592596115
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is caused by a regression in glib 2.86.1, see https://github.com/NixOS/nixpkgs/issues/464240#issuecomment-3571671190
