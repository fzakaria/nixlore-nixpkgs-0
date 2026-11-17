From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: fix missing symbol error on non-glibc platforms
Date: Tue, 17 Nov 2026 16:26:30 +0000
Message-ID: <589539.r5942341962@nixpkgs.nixlore.dev>
In-Reply-To: <589539@nixpkgs.nixlore.dev>
References: <589539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589539#pullrequestreview-5942341962
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

reading through the upstream source (notably https://github.com/krb5/krb5/blob/bdf3a4dc3c0b76492a5483e40b2112c801495795/src/include/k5-platform.h#L1119-L1125 and https://github.com/krb5/krb5/blob/bdf3a4dc3c0b76492a5483e40b2112c801495795/src/util/support/secure_getenv.c), patch and diff look reasonable, and indeed fixes the build (on darwin, and on linux when unconditional). thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
