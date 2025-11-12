From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Wed, 12 Nov 2025 21:34:54 +0000
Message-ID: <459651.c3524024795@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3524024795
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above comments share these points:
1. Use `<pkg>.overrideAttrs` instead of locally added `override` to override fetcher-constructed FODs.
2. Override `hash` consistently instead of `outputHash`.
