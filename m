From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-statemachine: 3.0.0 -> 3.2.0
Date: Thu, 18 Jun 2026 11:09:22 +0000
Message-ID: <532940.c4741343564@nixpkgs.nixlore.dev>
In-Reply-To: <532940@nixpkgs.nixlore.dev>
References: <532940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532940#issuecomment-4741343564
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very puzzling CI failure:

```
error: hash mismatch importing path '/nix/store/bl7rmhhsy7vjb9qm3jfwgqpv3cn7wfb1-openssl-3.6.2';
         specified: sha256:0nagwij5x8yi54380yw53xy1ksn9jclp98lxmizbqq6hgngqp553
         got:       sha256:1fypgxjwksn6kh2ig4fmaskfnflicjq60zf5il2s9nxblhkkvnww
```

Similar thing for treefmt lint

```
error: hash mismatch importing path '/nix/store/i8ykl6jr2x9x3bqv2m8l6gn6i2246lyr-nghttp3-1.15.0';
         specified: sha256:157s6qjhidk6asyg2qg6ga6s5a78hwg2al9dyaw8sxx8759q2qx6
         got:       sha256:07svi88q1qg2iyl50y9h19riy8mpcs2x3gw1rls264b6aq696xcs
```
