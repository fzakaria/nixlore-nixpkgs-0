From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Deprecate botan2
Date: Mon, 13 Oct 2025 22:40:18 +0000
Message-ID: <445861.c3399284578@nixpkgs.nixlore.dev>
In-Reply-To: <445861@nixpkgs.nixlore.dev>
References: <445861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445861#issuecomment-3399284578
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly considering quietly bundling botan2 inside it, given that it uses the most boring parts of it, not the ones with the interesting bugs being fixed. Although possibly it also means that a migration to botan3 is a small patch similar to botan2 patch I picked from the remains of the upstream. It is still the DVCS with the model-of-world making the most sense to me, so I will keep using it anyway.
