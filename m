From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recastnavigation: fix for CMake v4
Date: Thu, 21 Aug 2025 07:16:54 +0000
Message-ID: <435496.c3209314583@nixpkgs.nixlore.dev>
In-Reply-To: <435496@nixpkgs.nixlore.dev>
References: <435496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435496#issuecomment-3209314583
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triggered the re-run. So, we're still seeing this:

```
error: creating symlink '/build/tmp.TFiYIzmX4N/gcroots/profiles' -> '/build/tmp.TFiYIzmX4N/profiles': File exists
```

We had hoped this to go away with https://github.com/NixOS/nix/issues/2706, but apparently it's still there.
