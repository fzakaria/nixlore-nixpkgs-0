From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable afalgeng on RISC-V
Date: Thu, 19 Mar 2026 00:34:26 +0000
Message-ID: <501061.c4086620235@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061#issuecomment-4086620235
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, it doesn't currently. But did it when the workaround for `isAarch64` was added in #27979 in 2017? I honestly don't know. The upstream issue and commit talk about arm cross compilation as well.

If that is the case, and we might be able to even remove the `isAarch64` condition?
