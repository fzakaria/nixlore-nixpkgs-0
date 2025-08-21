From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 19:58:02 +0000
Message-ID: <435341.c3211906473@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3211906473
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking without `DOTNET_ROOT` set, so we could see if it's using the fallback from:

```
export DOTNET_ROOT=${DOTNET_ROOT-'/nix/store/7malkpbqjb0zlks4297lnhrrsvf6lv17-dotnet-sdk-wrapped-10.0.100-preview.6.25358.103/share/dotnet'}
```
