From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ceph: 20.2.1 -> 20.2.2
Date: Thu, 18 Jun 2026 10:29:55 +0000
Message-ID: <532516.c4741041313@nixpkgs.nixlore.dev>
In-Reply-To: <532516@nixpkgs.nixlore.dev>
References: <532516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532516#issuecomment-4741041313
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `treefmt` checks are failing unrelatedly with:

```
error: hash mismatch importing path '/nix/store/i8ykl6jr2x9x3bqv2m8l6gn6i2246lyr-nghttp3-1.15.0';
         specified: sha256:157s6qjhidk6asyg2qg6ga6s5a78hwg2al9dyaw8sxx8759q2qx6
         got:       sha256:07svi88q1qg2iyl50y9h19riy8mpcs2x3gw1rls264b6aq696xcs
```

or `nixpkgs-vet` with:

```
error: hash mismatch importing path '/nix/store/bl7rmhhsy7vjb9qm3jfwgqpv3cn7wfb1-openssl-3.6.2';
         specified: sha256:0nagwij5x8yi54380yw53xy1ksn9jclp98lxmizbqq6hgngqp553
         got:       sha256:1fypgxjwksn6kh2ig4fmaskfnflicjq60zf5il2s9nxblhkkvnww
```

Not sure what that is.
