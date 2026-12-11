From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 11 Dec 2026 08:50:14 +0000
Message-ID: <597441.c7615163994@nixpkgs.nixlore.dev>
In-Reply-To: <597441@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#issuecomment-7615163994
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211085014.VaIH_IpYS9NEE2bZz7x2Ywlu2AAQY1QA3jaqzB4_4BQ@z>

Outgoing:

>  Verified TLS connection established to gmail-smtp-in.l.google.com[2a00:1450:4001:c21::1a]:25: TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits) key-exchange X25519MLKEM768 server-signature ECDSA (prime256v1) server-digest SHA256

P384 certificates are fine. I've been running with P384 keys since 2020, back when Micrsoft didn't support them for mailing, but those days have long passed.
