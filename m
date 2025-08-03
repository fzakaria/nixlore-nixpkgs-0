From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty with lib.maintainers and lib.maintainers
Date: Sun, 03 Aug 2025 19:20:25 +0000
Message-ID: <428974.c3148646132@nixpkgs.nixlore.dev>
In-Reply-To: <428974@nixpkgs.nixlore.dev>
References: <428974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428974#issuecomment-3148646132
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so maybe make `with lib.maintainers [];` standard instead? in addition to the fact that the diff will be lower when adding a maintainer, a warning will also be displayed that there are no maintainers.
