From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: remove transmission_4-gtk from darwin channel blockers
Date: Wed, 04 Mar 2026 07:40:28 +0000
Message-ID: <496445.c3995834225@nixpkgs.nixlore.dev>
In-Reply-To: <496445@nixpkgs.nixlore.dev>
References: <496445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496445#issuecomment-3995834225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One confusing part is that the `darwin-tested` job isn't a subset of the `unstable` job.  That bit us here, as the `nixpkgs-unstable` channel did not get blocked by this failure but the backport did block `nixpkgs-unstable-25.11`.
