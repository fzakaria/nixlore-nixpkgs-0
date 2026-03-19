From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Thu, 19 Mar 2026 12:24:55 +0000
Message-ID: <500511.c4089772873@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4089772873
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 2 packages failed to build:
>    blendfarm
>    scarab

blendfarm appears to be broken in master, but scarab isn't.  Maybe it's an intermittent failure?  I'd like to know what's going on with that before merging.

I'd also like to make sure some of these leaf packages are tested.
