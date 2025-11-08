From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Sat, 08 Nov 2025 07:43:26 +0000
Message-ID: <459651.c3506110999@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3506110999
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally think 2 is the cleanest

@Pandapip1 Do you mean the following?
1. Yes. (Override FOD with `<pkg>.overrideAttrs`)
2. Yes. (Override with `hash`)
3. No. (Override inner FOD when wrapped)
