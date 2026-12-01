From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.18.8 -> 8.19.0
Date: Tue, 01 Dec 2026 08:46:35 +0000
Message-ID: <595694.c7305769016@nixpkgs.nixlore.dev>
In-Reply-To: <595694@nixpkgs.nixlore.dev>
References: <595694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595694#issuecomment-7305769016
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked the failures:

- `opencloud`: builds locally, probably flaky test
- `whisparr_3`: builds locally, probably flaky test
- `rayforge`: already broken on master ([hydra](https://hydra.nixos.org/build/355843847))
- `pleroma`: real regression, caused by `vix`, which is not compatible with vips 8.19 yet
