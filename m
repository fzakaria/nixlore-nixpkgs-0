From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sat, 21 Nov 2026 09:46:09 +0000
Message-ID: <591157.c7060794421@nixpkgs.nixlore.dev>
In-Reply-To: <591157@nixpkgs.nixlore.dev>
References: <591157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591157#issuecomment-7060794421
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be more comfortable disabling tests if the failure had been investigated and it's been decided it's reasonable. If we just disable any tests that fail, there's no point in running the tests.
