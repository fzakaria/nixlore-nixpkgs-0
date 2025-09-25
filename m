From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 08:08:33 +0000
Message-ID: <445812.c3332726257@nixpkgs.nixlore.dev>
In-Reply-To: <445812@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#issuecomment-3332726257
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are those new build failures?

Hi,

Im not sure have not log for python packages.
libsignal-ffi have issue with : SECP224R1
But https://github.com/google/boringssl/blob/a34ea4da91402cb24e635da0b5d755fb0086fd97/include/openssl/ec.h#L82C1-L82C29
So i think this update is breaking something im switch that to draft & go to fix issues for update properly this package.

Best Regards
