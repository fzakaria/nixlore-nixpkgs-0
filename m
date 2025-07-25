From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 25 Jul 2025 19:50:21 +0000
Message-ID: <428430.c3120143983@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3120143983
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did this regress recently? Otherwise I think it’s okay to wait for `staging`, since we’d want to clean this up on `staging` anyway. I’m also not sure how many rebuilds `pkgsStatic` is; we don’t build a full jobset on it, so maybe it’s fine to send to `master`?

this regressed Lix static builds :'( — why not send this and clean it up on staging (by reverting this) as well?
