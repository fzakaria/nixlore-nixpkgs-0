From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: Remove libsodium and libz transistive dependencies from bitcoin
Date: Mon, 29 Dec 2025 14:07:58 +0000
Message-ID: <474827.c3696630067@nixpkgs.nixlore.dev>
In-Reply-To: <474827@nixpkgs.nixlore.dev>
References: <474827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474827#issuecomment-3696630067
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not entirely sure I am happy about the changes.

@erikarvstedt @jonasnick what do you think?

@roconnor i think we need to keep the signing hook for darwin for binaries to work there. Or did you test this is no longer necessary?
