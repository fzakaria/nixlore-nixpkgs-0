From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: manually install icons and .desktop
Date: Tue, 07 Jul 2026 07:56:27 +0000
Message-ID: <538956.c4901456038@nixpkgs.nixlore.dev>
In-Reply-To: <538956@nixpkgs.nixlore.dev>
References: <538956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538956#issuecomment-4901456038
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR! I was developing my own fix around the same time, but after some deliberation I thought that these `subsituteInPlace` calls using the `.desktop` template would be too much of a maintenance burden long term, as you highlighted with the upcoming changes. I've opened https://github.com/NixOS/nixpkgs/pull/539093 which uses some patching to get the build script to create the `.desktop` template.

Thank you for highlighting the missing icons and the `mailspring.appdata.xml` file! I made sure to include those in my pr as well. I'd love to get your thoughts.
