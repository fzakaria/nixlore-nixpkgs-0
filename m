From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop references to config.pulseaudio
Date: Wed, 14 Oct 2026 15:08:47 +0000
Message-ID: <572569.r5520132502@nixpkgs.nixlore.dev>
In-Reply-To: <572569@nixpkgs.nixlore.dev>
References: <572569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572569#pullrequestreview-5520132502
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, maybe using `mkRemovedOptionModule` would be better, but we never fully removed a config option before, so this should be fine for now, but should be looked into if we remove more options.

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
