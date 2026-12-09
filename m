From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: add crypto backend selection
Date: Wed, 09 Dec 2026 23:29:02 +0000
Message-ID: <514447.c7569325977@nixpkgs.nixlore.dev>
In-Reply-To: <514447@nixpkgs.nixlore.dev>
References: <514447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514447#issuecomment-7569325977
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as of https://github.com/NixOS/nixpkgs/commit/3356ce65b594f281719577b902ea0ad9f5275e2a, we now link to aws-lc instead of openssl. since that supports all the features we want from the crypto backend (esp. pqc), i don't think there's a need to make it swappable. it's much easier for us to maintain and test one configuration rather than four, i think.
