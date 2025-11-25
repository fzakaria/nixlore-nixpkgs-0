From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Tue, 25 Nov 2025 12:09:03 +0000
Message-ID: <464333.c3575338830@nixpkgs.nixlore.dev>
In-Reply-To: <464333@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#issuecomment-3575338830
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If we now prefer a quantum safe key-exchange, shall AES-256 ciphers be moved to the front of the nginx server side ciphers list?
> 
> That will have no impact unless we also prefer server ciphers, no? And if we want to do that requires further research IMO.

If you are a user that seriously believes in a quantum threat, you should probably do that.
Perhaps, this is too expensive for most users who doesn't have to do any PQC transition whatsover and can be relegated to a `recommendedPqcTlsSettings` with a proper explanation this comes with 40 % performance penalty because of AES256.
