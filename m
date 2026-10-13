From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 12:41:54 +0000
Message-ID: <555427.r5503470644@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#pullrequestreview-5503470644
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few notes:

> Use the Vulkan RPATH addition in *postFixup* instead of the `LD_LIBRARY_PATH` wrapper, **and enable `strictDeps`**

`buildRustPackage` already enabled `strictDeps` by default, so you don't need to do this one.
