From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Sat, 11 Oct 2025 00:55:00 +0000
Message-ID: <435964.c3392692219@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3392692219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mind has also changed, echoing what @philiptaron mentioned, all in-tree uses of `fetchFromSavannah` on unique (as in, not tied to any autogeneration) packages have been replaced. It doesn't seem fair to me anymore to insist on deprecation over semantics.
