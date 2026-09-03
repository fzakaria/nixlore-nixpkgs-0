From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdjango: drop
Date: Thu, 03 Sep 2026 13:09:53 +0000
Message-ID: <559395.c5526294317@nixpkgs.nixlore.dev>
In-Reply-To: <559395@nixpkgs.nixlore.dev>
References: <559395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559395#issuecomment-5526294317
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `libusermetrics` switched to a vendored copy of this library at some point, let me submit a patch for that…

I'm aware that qdjango is dead, and so are the lomiri upstream devs. I'm waiting for https://gitlab.com/ubports/development/core/libusermetrics/-/merge_requests/24 to get finalised & merged so we can fully get rid of it in both of our trees.
