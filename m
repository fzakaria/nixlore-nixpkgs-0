From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {mumble, murmur}: fix build with Protobuf 34
Date: Fri, 20 Mar 2026 19:58:48 +0000
Message-ID: <501698.c4100666072@nixpkgs.nixlore.dev>
In-Reply-To: <501698@nixpkgs.nixlore.dev>
References: <501698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501698#issuecomment-4100666072
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured since the Protobuf-34-as-default just merged today it was best to keep things the way they were, but it looks like there aren't any other issues with just suppressing the warnings.

I checked upstream and it looks like they test on the Protobuf in `ubuntu-latest` in GitHub Actions (v21.12 from Dec. 2022 with a stack of Debian patches) so we're already pretty far ahead.
