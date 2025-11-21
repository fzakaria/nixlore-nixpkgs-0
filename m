From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Fri, 21 Nov 2025 21:24:37 +0000
Message-ID: <463804.c3564637031@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3564637031
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug fixed:
https://github.com/geogebra/giac/commit/46ac76f6bc89be45bac78c90f46fa0f783719f32
It will return Gamma(n+1)*s^(-n-1)
The issue was with the antiderivative expressed in terms of igamma, where igamma limit at +infinity is not 0 (unlike other antiderivatives you get with Laplace transform).
I will update giac source tarball next week.
