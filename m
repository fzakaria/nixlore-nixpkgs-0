From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 5.8.0 -> 5.9.0
Date: Fri, 23 Jan 2026 01:21:52 +0000
Message-ID: <482739.r3695299521@nixpkgs.nixlore.dev>
In-Reply-To: <482739@nixpkgs.nixlore.dev>
References: <482739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482739#pullrequestreview-3695299521
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me
```
❯ ./result/bin/ykman info
Device type: YubiKey 5 NFC
Serial number: <redacted>
Firmware version: 5.2.7
Form factor: Keychain (USB-A)
Enabled USB interfaces: FIDO, CCID
NFC transport is enabled

Applications	USB          	NFC
Yubico OTP  	Disabled     	Disabled
FIDO U2F    	Enabled      	Enabled
FIDO2       	Enabled      	Enabled
OATH        	Disabled     	Disabled
PIV         	Disabled     	Disabled
OpenPGP     	Enabled      	Disabled
YubiHSM Auth	Not available	Not available
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
