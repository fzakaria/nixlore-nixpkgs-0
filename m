From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.4.14 -> 1.4.15
Date: Tue, 27 Jan 2026 14:44:59 +0000
Message-ID: <482159.c3805630226@nixpkgs.nixlore.dev>
In-Reply-To: <482159@nixpkgs.nixlore.dev>
References: <482159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482159#issuecomment-3805630226
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should already be available through the main nix cache:

```
fabian@fabian-desktop ~/D/O/n/main (main)> nom build .#tdb
this path will be fetched (0.07 MiB download, 0.28 MiB unpacked):
  /nix/store/v09hmc17rlranb0684nr4221p51d593a-tdb-1.4.15
copying path '/nix/store/v09hmc17rlranb0684nr4221p51d593a-tdb-1.4.15' from 'https://cache.nixos.org'
┏━━━ Downloads       │ Host                          
┃        │     │     │ localhost                     
┃        │ ↓ 1 │     │ https://cache.nixos.org       
┗━ ∑ ↓ 0 │ ↓ 1 │ ⏸ 0 │ Finished at 08:44:05 after 23s
```
