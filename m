From: "MarinPostma" <MarinPostma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: reduce src tarball size
Date: Tue, 11 Nov 2025 19:47:32 +0000
Message-ID: <460072.c3518514513@nixpkgs.nixlore.dev>
In-Reply-To: <460072@nixpkgs.nixlore.dev>
References: <460072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460072#issuecomment-3518514513
X-GitHub-Login: MarinPostma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze  getting a hash mismatch error since this got merged:

platform: `aarch64-darwin`
```
error: hash mismatch in fixed-output derivation '/nix/store/w4cc48ai29177zz794nrypaf62cwcisl-clickhouse-v25.10.1.3832-stable.tar.gz.drv':
         specified: sha256-UqdwZRJWMo2KTlZ1W3MnbXg1EhK/ifjQRciPcWiFYTk=
            got:    sha256-zP/SLsVgn5zDCvK3oH76sLPZfJgj6GAVShyLDbdnJL4=
```
