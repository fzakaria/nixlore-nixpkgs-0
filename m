From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-downloader: init at 32
Date: Mon, 20 Apr 2026 19:57:59 +0000
Message-ID: <507156.c4283868205@nixpkgs.nixlore.dev>
In-Reply-To: <507156@nixpkgs.nixlore.dev>
References: <507156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507156#issuecomment-4283868205
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, so I may need to use this:

```nix
  dotnet-runtime =
    with dotnetCorePackages;
    combinePackages [
      runtime_9_0
      aspnetcore_9_0
    ];
```

I am waiting for Hydra to build the current .NET runtimes and SDKs in the master branch because they are too expensive to build on my laptop.
