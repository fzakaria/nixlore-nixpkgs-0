From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Thu, 13 Nov 2025 02:58:14 +0000
Message-ID: <459651.c3524974766@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3524974766
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's nothing to solve. overrideAttrs exists to override the attrs passed to mkDerivation. And mkDerivation allows passing arbitrary attrs.

I don't want to go too off-topic (that's why I suggested a separate issue), but I don't see this as an insurmountable problem. I'm spitballing a bit here, but there could, for example, be something like an optional `restrictOverrides` field which if set to true restricts overrides to attrs that are actually defined in the `mkDerivation` call.
