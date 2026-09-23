From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2026.04.0+526 -> 2026.09.0+174
Date: Wed, 23 Sep 2026 08:58:07 +0000
Message-ID: <562575.c5791964823@nixpkgs.nixlore.dev>
In-Reply-To: <562575@nixpkgs.nixlore.dev>
References: <562575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562575#issuecomment-5791964823
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly LGTM,
AFAICT the yauzl patch is now redundant.
I'll check if everything's working, amend the commit with the removal of the yauzl patch (and deletion of both it and the electron patch).
