From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Mon, 23 Mar 2026 07:56:48 +0000
Message-ID: <502018.c4108668124@nixpkgs.nixlore.dev>
In-Reply-To: <502018@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#issuecomment-4108668124
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @neobrain I didn't look into it but this makes me think the other nixpkgs dependencies may not be used correctly either. i.e.

Yes, that sounds very likely. I didn't fully understand why these dependencies specifically were taken from nixpkgs previously, but now that I do it seems this change should be applied to each of them.

Perhaps this might also speed up the update/build time a little and reduce the runtime bundle size somewhat?
