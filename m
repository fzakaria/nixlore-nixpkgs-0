From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gstreamer: incomplete fix of cve-2026-1940
Date: Thu, 26 Mar 2026 19:12:25 +0000
Message-ID: <503018.c4137558677@nixpkgs.nixlore.dev>
In-Reply-To: <503018@nixpkgs.nixlore.dev>
References: <503018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503018#issuecomment-4137558677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/500412 didn't fix this. Should we apply https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/10903.patch using `fetchpatch`?
cc @hesiod and @vcunat who opened/merged https://github.com/NixOS/nixpkgs/pull/500412
