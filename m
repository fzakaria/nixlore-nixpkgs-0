From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: fix musl cross and static tests
Date: Tue, 03 Nov 2026 00:41:24 +0000
Message-ID: <569499.c6592277490@nixpkgs.nixlore.dev>
In-Reply-To: <569499@nixpkgs.nixlore.dev>
References: <569499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569499#issuecomment-6592277490
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/580949

also see https://github.com/NixOS/nixpkgs/pull/581205. it restricts the new flag to just `isStatic` instead of `isStatic && isMusl`: not sure if you have any opinions about that difference?
