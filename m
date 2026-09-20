From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: aarch64-linux packages that have never built successfully on Hydra
Date: Sun, 20 Sep 2026 23:27:32 +0000
Message-ID: <565344.c5753508117@nixpkgs.nixlore.dev>
In-Reply-To: <565344@nixpkgs.nixlore.dev>
References: <565344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565344#issuecomment-5753508117
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think a bunch of these have failures that aren't aarch64 specific eg the postgres extensions and some of the python packages i spot checked but there's probably more. how did you enumerate this package list?

I'm pretty sure some of these are broken across platforms. I only parsed all the Hydra failures for aarch64-linux and sorted them by their last successful build. They've never built successfully for a variety of reasons, so they need some investigating. Similar to https://github.com/NixOS/nixpkgs/issues/563742 (Darwin)
