From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sat, 05 Dec 2026 22:55:43 +0000
Message-ID: <598096.c7447167044@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7447167044
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The google timeline is to reject non-PQC crypto starting mid-march
> 
> Is this referring to the [Google Chrome announcement](https://blog.google/security/keeping-https-connections-safe-in-chrome/)? In that post, they're just distrusting P-256 in March; there isn't a timeline for PQC (they even say that PQC in Chrome will require MTCs) and they only require [CNSA 1.0](https://en.wikipedia.org/wiki/Commercial_National_Security_Algorithm_Suite#CNSA_1.0) compliance (which includes non-PQ P-384 and RSA-3072)

(interestingly they're also making an effort to _block_ PQ X.509 certificates via CT log restrictions, on top of requiring MTCs, but not relevant here)
