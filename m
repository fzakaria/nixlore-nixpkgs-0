From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kanidm: cleanup versions before 1.10 and improve release process
Date: Fri, 02 Oct 2026 17:21:14 +0000
Message-ID: <569150.r5394703769@nixpkgs.nixlore.dev>
In-Reply-To: <569150@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150#pullrequestreview-5394703769
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The cleanup looks good to me. I haven't properly reviewed the helper script (only skimmed through it). But since it isn't executed without explicitly running it that seems fine.

I think one could consider giving #569179 like a week headstart. Then in theory there was a chance to leave kanidm_1_9 before it was dropped but since there has been a warning for quite some time the chances that it actually helps somoene are probably slim in such a short window. So wanting to be done with this also seems fine.

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
