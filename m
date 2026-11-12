From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: november 2026 releases
Date: Thu, 12 Nov 2026 12:00:36 +0000
Message-ID: <586420.c6823017607@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420#issuecomment-6823017607
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Tested the `-bin` SDK from this PR on aarch64-darwin (macOS 27.2.1, Determinate Nix 3.24.1) at 6bca5b306cc35f001e2fff6408520ce48fcaa47f:

```
$ nix build github:corngood/nixpkgs/6bca5b306cc35f001e2fff6408520ce48fcaa47f#dotnetCorePackages.sdk_11_0-bin
$ ./result/bin/dotnet --version
11.0.100
$ ./result/bin/dotnet new console -lang F# && ./result/bin/dotnet run
Hello from F#
```

The build, `dotnet new` (net11.0) and `dotnet run` all work. I did not build the source-built SDK or test other platforms.
