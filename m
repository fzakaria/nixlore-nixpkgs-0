From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Thu, 27 Aug 2026 10:11:50 +0000
Message-ID: <550650.c5437526857@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5437526857
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this probably wouldn't work with the userspace resource manager or direct tpm device access. Don't necessarily think that's a merge blocker, but I'd at least document it.

For allow-listing the tpmrm, is there an api surface to allow by class of device rather than specific device? I was able to use that type of functionality with udev to set permissions on all tpm/tpmrm devices regardless of name.
