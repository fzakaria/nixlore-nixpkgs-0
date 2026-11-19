From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Thu, 19 Nov 2026 14:01:27 +0000
Message-ID: <580909.c7011308564@nixpkgs.nixlore.dev>
In-Reply-To: <580909@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#issuecomment-7011308564
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some suggested changes that should let this compile with our Swift 6.4 toolchain. For SDK-specific macros, we have implementations of SwiftUI and FoundationModels macros in `open-apple-macros` (with stubs for Previews). For other macros, we also have `darwin.xcode-macros`, but that adds a dependency on Xcode to copy them out.

There’s more on Swift macros in the [documentation](https://nixos.org/manual/nixpkgs/unstable/#ssec-swift-macros).
