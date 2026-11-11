From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-blosc2: skip tests with zfp override
Date: Wed, 11 Nov 2026 11:57:04 +0000
Message-ID: <586685.c6795158216@nixpkgs.nixlore.dev>
In-Reply-To: <586685@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685#issuecomment-6795158216
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to avoid the overrideAttrs. Can this logic be moved into c-blosc2 based on `zfp.bitStreamWordSize`?
