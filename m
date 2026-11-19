From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berd: init at 0.6.5
Date: Thu, 19 Nov 2026 11:03:35 +0000
Message-ID: <580616.c7007250947@nixpkgs.nixlore.dev>
In-Reply-To: <580616@nixpkgs.nixlore.dev>
References: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616#issuecomment-7007250947
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin failure isn't from this package. SwiftUI's `@State` stopped compiling with Swift 6.4, tracked in #590363.
