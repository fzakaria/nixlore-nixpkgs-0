From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Fri, 10 Apr 2026 03:41:30 +0000
Message-ID: <508474.c4220080794@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#issuecomment-4220080794
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I tried to get it down to zero rebuilds, but I don’t think that’s easily doable due to how the SDK is overlayed through the stdenv bootstrap.~~

I got rid of the rebuilds.
