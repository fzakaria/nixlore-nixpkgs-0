From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 06 Dec 2026 19:56:47 +0000
Message-ID: <598096.c7463848921@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7463848921
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LibreSSL entries are incorrect. [LibreSSL supports MLKEM768_X25519 since 4.3.0](https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.3.0-relnotes.txt), and [since 4.4.0 it is the preferred group for TLS 1.3 connections](https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.0-relnotes.txt). Also, the existence of 4.4.1 does not mean that 4.3.5 is outdated; 4.3 and 4.4 are parallel branches. 4.3.5 is the latest in 4.3, and 4.4.1 the latest in 4.4. You can read more about the LibreSSL release process [here](https://www.libressl.org/releases.html).
