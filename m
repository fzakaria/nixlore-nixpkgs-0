From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Sat, 13 Dec 2025 10:18:19 +0000
Message-ID: <468844.c3649185578@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#issuecomment-3649185578
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that exposing just the manager derivation would make it impossible to override e.g. version+src or patches, as the kresd part would be unable to react to this override.  Not critical, I guess, but not great.  If we keep the layout as is, it's some extra work but not too bad.

I don't know if there's some better way of doing this.  In the meantime I'm working on less radical changes that should help (especially with `extraFeatures`).
