From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] requireFile: set `unfree` license by default
Date: Mon, 18 May 2026 07:21:32 +0000
Message-ID: <515536.c4475325986@nixpkgs.nixlore.dev>
In-Reply-To: <515536@nixpkgs.nixlore.dev>
References: <515536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515536#issuecomment-4475325986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `requireFile` should just set `lib.licenses.unfree` instead?  (by default)  That would propagate to everything using it transitively.  For anyone, even outside Hydra.

It would be a somewhat breaking change, as users might need to deal with their unfree-settings.  But I think we typically do use `requireFile` for cases where that file is non-redistributable (and therefore unfree), so I'd say it would be a correction.
