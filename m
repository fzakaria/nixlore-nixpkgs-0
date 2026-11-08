From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rchitect: 0.4.10 -> 0.5.2, python3Packages.radian: 0.6.15 -> 0.7.1, radianWrapper: Convert to structuredAttrs
Date: Sun, 08 Nov 2026 12:04:50 +0000
Message-ID: <574718.c6721256991@nixpkgs.nixlore.dev>
In-Reply-To: <574718@nixpkgs.nixlore.dev>
References: <574718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574718#issuecomment-6721256991
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kupac Basically turns out radian is re-exec'd once during startup after the latest update. I've just pushed a package update here. https://github.com/NixOS/nixpkgs/pull/584913. Please test it out once to see if it works for you, if yes, we'll merge it and call it fixed.
