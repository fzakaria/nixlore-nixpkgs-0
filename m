From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Fri, 15 Aug 2025 13:36:04 +0000
Message-ID: <429189.r3123873357@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#pullrequestreview-3123873357
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i kind of like this change because it opens up the possibility to properly mimic the open submodules type. freeformType is nice, but has its problems, with infinite recursion when refering to config.

The same change could also be applied to listOf but thats a bit harder because of the list merging not ensuring the index stays constant after merging :thinking:
