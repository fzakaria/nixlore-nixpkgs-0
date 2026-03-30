From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 30 Mar 2026 14:53:15 +0000
Message-ID: <504471.c4155679507@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4155679507
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for `ustream-ssl` and `libubox`, it should be no problem to move to mbedtls or openssl. ~I'm not quite sure why they were specifically using woflssl in the first place.~ They are both packages from the Openwrt project, and Openwrt moved back to mbedtls as the default a couple of years ago due to ABI instabilities in wolfssl.
