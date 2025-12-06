From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Sat, 06 Dec 2025 22:40:32 +0000
Message-ID: <468273.c3621313612@nixpkgs.nixlore.dev>
In-Reply-To: <468273@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#issuecomment-3621313612
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what error were you seeing when building onetbb? in particular i'm wondering if the [simple fix](https://github.com/NixOS/nixpkgs/pull/468552) for `pkgsStatic.onetbb` could also be made to apply for the cygwin build.
