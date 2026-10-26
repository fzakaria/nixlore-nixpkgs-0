From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Mon, 26 Oct 2026 16:29:34 +0000
Message-ID: <579247.c6421365640@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6421365640
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there are a lot of fragile hacks here to force it to use the system brotli, should we perhaps delete the vendored one in patchPhase?
