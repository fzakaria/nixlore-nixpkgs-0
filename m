From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8..10}.vmr: fix darwin build
Date: Tue, 07 Oct 2025 20:43:55 +0000
Message-ID: <449614.c3378645994@nixpkgs.nixlore.dev>
In-Reply-To: <449614@nixpkgs.nixlore.dev>
References: <449614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449614#issuecomment-3378645994
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like darwin builds have been broken on https://github.com/dotnet/runtime/issues/119706, presumably since clang-21.

Locally I was able to build stage0, but I get intermittent segfaults when running `dotnet`.
