From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop mbedtls
Date: Sun, 08 Nov 2026 20:19:57 +0000
Message-ID: <574931.c6726608899@nixpkgs.nixlore.dev>
In-Reply-To: <574931@nixpkgs.nixlore.dev>
References: <574931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574931#issuecomment-6726608899
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrt canokey-qemu (and presumably canokey-usbip): it looks like it only depends on tf-psa-crypto via https://github.com/canokeys/canokey-crypto/tree/2217732a29d750400778900d17adf8aa6dd77bda and not the full mbedtls. This means that these projects are not affected by the announcement. (I know that they vendor an old version and all that but it's not the subject of this issue).
