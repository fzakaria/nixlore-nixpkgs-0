From: "KiKoS0" <KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inngest: use upstream release binaries
Date: Sun, 04 Oct 2026 02:38:15 +0000
Message-ID: <557842.c5975849343@nixpkgs.nixlore.dev>
In-Reply-To: <557842@nixpkgs.nixlore.dev>
References: <557842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557842#issuecomment-5975849343
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I understand that building from source is preferred, and the size of the build itself isn't really the point. 
The issue is that the SSPL license prevents it from ever being served by the Nixpkgs cache, so every end user has to pay that cost themselves. In practice that means a 20-minute build for every version bump on connections that are nowhere near first-world speeds (personally experienced), versus maintaining a tiny custom flake that fetches the upstream binary directly; Which seems like a pretty poor outcome for the package.
