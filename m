From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: avoid using singleton lists for licenses
Date: Sat, 11 Jul 2026 20:14:28 +0000
Message-ID: <535754.r4678692959@nixpkgs.nixlore.dev>
In-Reply-To: <535754@nixpkgs.nixlore.dev>
References: <535754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535754#pullrequestreview-4678692959
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good, It would be good include other cases like `with lib.licences; * ++ [ * ];` in a future pr.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
