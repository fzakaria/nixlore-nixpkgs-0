From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Sat, 11 Jul 2026 02:36:36 +0000
Message-ID: <539798.c4941733688@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-4941733688
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's definitely a breaking change, as discussed.

I meant specifically the code. However, the change in the API is definitely breaking. I was talking about breaking something internally.

> IMO this would be a good way to avoid the breaking change and keep the flexibility.

> e.g. godot-mono, godot-mono.override { dotnet-sdk = dotnet_sdk_10; }, godot-mono.override { dotnet-sdk = null; }

So no ability to specify multiple versions? But since NixOS supports installing multiple versions of .NET SDK at once, this functionality should be also exposed to Godot Mono, I think. Because why is `dotnet` and, let's say, VSCode allowed to see multiple SDK versions, but Godot isn't?

So I personally don't see a good way to solve this without a breaking change.
