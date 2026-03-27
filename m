From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Fri, 27 Mar 2026 05:17:24 +0000
Message-ID: <498033.c4140269299@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4140269299
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin I was pretty sure the issue you were seeing was related to #464575, but when you mention that it's still happening without `combinePackages` that stumped me a little.

As for the issue with garbage collection, I removed `dontFixup = true` from the workload derivation, which should resolve that issue.
