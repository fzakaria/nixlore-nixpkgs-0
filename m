From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 1.143.0 -> 1.146.0
Date: Fri, 07 Nov 2025 07:58:11 +0000
Message-ID: <459380.c3501173687@nixpkgs.nixlore.dev>
In-Reply-To: <459380@nixpkgs.nixlore.dev>
References: <459380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459380#issuecomment-3501173687
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebuild: linux 7332, darwin 5080

Uh, do we need so many rebuilds to fix that error?  I'm cautious about throwing away too many builds in the progressing `staging-next`.  If targeting `staging`, it wouldn't matter, but that would mean the fix getting to master about two weeks later than via `staging-next` currently.
