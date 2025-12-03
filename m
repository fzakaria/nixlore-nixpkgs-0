From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add whip muxer support to ffmpeg 8.0+ packages
Date: Wed, 03 Dec 2025 08:03:44 +0000
Message-ID: <467371.c3605560049@nixpkgs.nixlore.dev>
In-Reply-To: <467371@nixpkgs.nixlore.dev>
References: <467371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467371#issuecomment-3605560049
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this is not enabled is because we use GnuTLS as our TLS lib, but this format requires OpenSSL to be used as the TLS lib.

Also cc @Atemu and @emilazy
