From: "haoren-zhou" <haoren-zhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nixos/limine: avoid rewriting boot order on update
Date: Fri, 11 Sep 2026 15:38:51 +0000
Message-ID: <562323.c5636890860@nixpkgs.nixlore.dev>
In-Reply-To: <562323@nixpkgs.nixlore.dev>
References: <562323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562323#issuecomment-5636890860
X-GitHub-Login: haoren-zhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning is expected, caused by formatting differences between `master` and `release-26.05`. This preserves release branch formatting while applying the same change as #545167.
