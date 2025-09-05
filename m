From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 29.0 -> 29.1
Date: Fri, 05 Sep 2025 11:17:29 +0000
Message-ID: <440372.c3257994824@nixpkgs.nixlore.dev>
In-Reply-To: <440372@nixpkgs.nixlore.dev>
References: <440372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440372#issuecomment-3257994824
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 440372` seems to fail without a clear error:

```
...
gpg: WARNING: This key is not certified with a trusted signature!
gpg:          There is no indication that the signature belongs to the owner.
Primary key fingerprint: 67AA 5B46 E7AF 7805 3167  FE34 3B8F 814A 7842 18F8
     Subkey fingerprint: A008 3660 F235 A270 00CD  3C81 CE6E C499 45C1 7EA6
Checking if public key 152812300785C96444D3334D17565732E08E5E41 signed the checksum file...
OK
Checking if public key 9EDAFF80E080659604F4A76B2EBB056FD847F8A7 signed the checksum file...
OK
Checking if public key 71A3B16735405025D447E8F274810B012346C9A6 signed the checksum file...
OK
Checking if public key 6B002C6EA3F91B1B0DF0C9BC8F617F1200A6D25C signed the checksum file...
OK
Checking if public key D1DBF2C4B96F2DEBF4C16654410108112E7EA81F signed the checksum file...
OK
```
