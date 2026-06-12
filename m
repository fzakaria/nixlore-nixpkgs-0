From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Fri, 12 Jun 2026 07:05:30 +0000
Message-ID: <509812.c4688330098@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812#issuecomment-4688330098
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Looks like it may fail if `sandbox` is set to `false` or `relaxed`, and it will always succeed when `true`.~~

EDIT: root cause seems to be https://github.com/firewalld/firewalld/issues/1571
