From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libddwaf: init at 2.1.0
Date: Sat, 17 Oct 2026 00:49:32 +0000
Message-ID: <574535.c6227575615@nixpkgs.nixlore.dev>
In-Reply-To: <574535@nixpkgs.nixlore.dev>
References: <574535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574535#issuecomment-6227575615
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have not contributed much to nixpkgs before and will be sure to review the contributimg guide; apologies. I created a new PR because it is targeting a newer version of the library. I thought it would be cleaner to make a new branch/PR/etc rather than have the branch name not align and previous irrelevant PR comments be present.

As for what will use this library, newer versions of [phpExtensions.datadog_trace](https://search.nixos.org/packages?channel=unstable&query=datadog#show=phpExtensions.datadog_trace) now require it.
