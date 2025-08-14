From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.8 -> 4.22.3
Date: Thu, 14 Aug 2025 22:08:55 +0000
Message-ID: <433796.c3189995819@nixpkgs.nixlore.dev>
In-Reply-To: <433796@nixpkgs.nixlore.dev>
References: <433796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433796#issuecomment-3189995819
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
check-pkg-config-samba> checking pkg-config module dcerpc_samr in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> Package dcerpc_samr was not found in the pkg-config search path.
check-pkg-config-samba> Perhaps you should add the directory containing `dcerpc_samr.pc'
check-pkg-config-samba> to the PKG_CONFIG_PATH environment variable
check-pkg-config-samba> No package 'dcerpc_samr' found
check-pkg-config-samba> ❌ pkg-config module dcerpc_samr was not found
check-pkg-config-samba> checking pkg-config module dcerpc in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> Package dcerpc was not found in the pkg-config search path.
check-pkg-config-samba> Perhaps you should add the directory containing `dcerpc.pc'
check-pkg-config-samba> to the PKG_CONFIG_PATH environment variable
check-pkg-config-samba> No package 'dcerpc' found
check-pkg-config-samba> ❌ pkg-config module dcerpc was not found
check-pkg-config-samba> checking pkg-config module ndr_krb5pac in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module ndr_krb5pac exists at version 0.0.1 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module ndr_nbt in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module ndr_nbt exists at version 0.0.1 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module ndr_standard in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module ndr_standard exists at version 0.0.1 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module ndr in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module ndr exists at version 6.0.0 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module netapi in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module netapi exists at version 1.0.0 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module samba-credentials in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> Package samba-credentials was not found in the pkg-config search path.
check-pkg-config-samba> Perhaps you should add the directory containing `samba-credentials.pc'
check-pkg-config-samba> to the PKG_CONFIG_PATH environment variable
check-pkg-config-samba> No package 'samba-credentials' found
check-pkg-config-samba> ❌ pkg-config module samba-credentials was not found
check-pkg-config-samba> checking pkg-config module samba-hostconfig in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> Package samba-hostconfig was not found in the pkg-config search path.
check-pkg-config-samba> Perhaps you should add the directory containing `samba-hostconfig.pc'
check-pkg-config-samba> to the PKG_CONFIG_PATH environment variable
check-pkg-config-samba> No package 'samba-hostconfig' found
check-pkg-config-samba> ❌ pkg-config module samba-hostconfig was not found
check-pkg-config-samba> checking pkg-config module samba-util in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module samba-util exists at version 0.0.1 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module samdb in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> Package samdb was not found in the pkg-config search path.
check-pkg-config-samba> Perhaps you should add the directory containing `samdb.pc'
check-pkg-config-samba> to the PKG_CONFIG_PATH environment variable
check-pkg-config-samba> No package 'samdb' found
check-pkg-config-samba> ❌ pkg-config module samdb was not found
check-pkg-config-samba> checking pkg-config module smbclient in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module smbclient exists at version 0.8.0 != 4.22.3 (drv version)
check-pkg-config-samba> checking pkg-config module wbclient in /nix/store/dk1w1qgx2adcfcv32bxd6qgzqj8841s4-samba-4.22.3-dev
check-pkg-config-samba> ℹ️ pkg-config module wbclient exists at version 0.16 != 4.22.3 (drv version)
check-pkg-config-samba> 5 modules not found
check-pkg-config-samba> These modules were available in the input propagation closure:
check-pkg-config-samba> netapi       Samba libnetapi - A library to control CIFS servers
check-pkg-config-samba> smbclient    smbclient - A SMB library interface
check-pkg-config-samba> ndr_nbt      ndr-nbt - NDR marshallers for nbt formats
check-pkg-config-samba> samba-util   samba-util - Samba utility functions
check-pkg-config-samba> ndr_standard ndr-standard - NDR marshallers for the standard set of DCE/RPC interfaces
check-pkg-config-samba> wbclient     wbclient - Winbind client
check-pkg-config-samba> ndr_krb5pac  ndr-krb5pac - NDR marshallers for the KRB5 PAC formats
check-pkg-config-samba> ndr          ndr - Network Data Representation Core Library
check-pkg-config-samba> 8 version mismatches
```

No idea how to get these missing pkgconfig files.

@aneeshusa (maintainer)
@anthonyroussel (pkg-config test)
