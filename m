From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Tue, 12 Aug 2025 13:32:52 +0000
Message-ID: <432183.c3179363118@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3179363118
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is likely not how you (intend to) do things in Nix land, but it'd be possible to just keep the binaries Heroic ships instead of building them yourself. FWIW this is how basically every other Linux package of Heroic works

Ideally in Nix you want to build everything from source. For these Heroic components, though, I can see it being better to just put in the pre-compiled binaries, as I don't think these components are used in other software at this point in time. We can also have our cake and eat it too by having separate derivations for them (for the 'latest' versions only), and in the heroic package, just have the binaries downloaded. This is just my opinion and hope to see others' opinions.
