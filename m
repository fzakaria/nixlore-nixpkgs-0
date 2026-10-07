From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Wed, 07 Oct 2026 04:06:02 +0000
Message-ID: <538579.rc4202948771@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r4202948771
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix

Makes it build faster:
```suggestion

  enableParallelBuilding = true;

```
