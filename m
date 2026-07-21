From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbde: fuse -> fuse3
Date: Tue, 21 Jul 2026 14:08:38 +0000
Message-ID: <544222.r4745515036@nixpkgs.nixlore.dev>
In-Reply-To: <544222@nixpkgs.nixlore.dev>
References: <544222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544222#pullrequestreview-4745515036
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with a freshly created VHDX in Windows, containing a BDE-encrypted volume, the built `libbde` can inspect and mount the BDE volume (giving a decrypted raw partition file at the mountpoint).

Reviewed-by: ShadowRZ <ShadowRZ@users.noreply.github.com>
