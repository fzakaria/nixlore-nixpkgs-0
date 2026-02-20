From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Fri, 20 Feb 2026 18:11:10 +0000
Message-ID: <492469.c3936373385@nixpkgs.nixlore.dev>
In-Reply-To: <492469@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#issuecomment-3936373385
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor does the coordinator ever write files?
I found the read of the `places.yml`, but nothing else.

If so, we might even add `RootEphemeral=`, to run in a copy of the root file system instead of itself, right?
