From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Unclear how to build dockerTools examples
Date: Thu, 18 Dec 2025 15:10:54 +0000
Message-ID: <472059.c3670781004@nixpkgs.nixlore.dev>
In-Reply-To: <472059@nixpkgs.nixlore.dev>
References: <472059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472059#issuecomment-3670781004
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the three parameters
```nix
{
  dockerTools,
  buildEnv,
  redis,
}
```
are not provided by the caller. Aren't they just available in `pkgs`?
