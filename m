From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Thu, 19 Nov 2026 11:03:33 +0000
Message-ID: <580909.c7007250462@nixpkgs.nixlore.dev>
In-Reply-To: <580909@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#issuecomment-7007250462
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin failure isn't from this package. SwiftUI's `@State` stopped compiling with Swift 6.4, tracked in #590363.
