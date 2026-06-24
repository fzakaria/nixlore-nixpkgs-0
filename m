From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Wed, 24 Jun 2026 06:50:05 +0000
Message-ID: <514056.c4786641818@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4786641818
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need 1.28.x on unstable eventually anyways. I'd argue if we need to do that anyways, there is not much point waiting for an update that may or may not happen "soon" if we already are shipping code of questionable security we can fix basically immediately.

But sure, for a 26.05 backport, gstreamer 1.26.12 is probably more appropriate if it arrives before the next 26.05 staging cycle we run.
