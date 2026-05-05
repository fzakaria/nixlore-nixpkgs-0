From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Tue, 05 May 2026 10:14:02 +0000
Message-ID: <516773.c4378336852@nixpkgs.nixlore.dev>
In-Reply-To: <516773@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#issuecomment-4378336852
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was talking with @flabbet about the Avalon workaround I had to do and just learned they are using a custom nuget source for this package, no idea why `buildDotnetModule` is not using the `nuget.config` tho. But for what I see the only change they did in the forked avalonia that affects linux is regarding pen support, and I tested this build with my Huion and it worked fine.
