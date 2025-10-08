From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbootxyz-efi: Add aarch64 blob and updater script
Date: Wed, 08 Oct 2025 13:04:47 +0000
Message-ID: <449660.c3381438294@nixpkgs.nixlore.dev>
In-Reply-To: <449660@nixpkgs.nixlore.dev>
References: <449660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449660#issuecomment-3381438294
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made adjustments to the first attempt;
- use SRI hash instead of fetchurl.sha256 attribute
- changed update script based on the conversation in this nix-update issue https://github.com/Mic92/nix-update/issues/479
