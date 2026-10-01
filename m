From: "DeepslateQAQ" <DeepslateQAQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: downloads now require a time-limited signed URL (403 without it)
Date: Thu, 01 Oct 2026 14:37:27 +0000
Message-ID: <569048.c5933693628@nixpkgs.nixlore.dev>
In-Reply-To: <569048@nixpkgs.nixlore.dev>
References: <569048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569048#issuecomment-5933693628
X-GitHub-Login: DeepslateQAQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #564893 (`qq: 3.2.32 -> 3.2.34`), which replaces `fetchurl` with a fixed-output fetcher that calls `trpc.qqntv2.urlsign.UrlSign/GetSign` at build time — the same approach suggested here, and already approved by a package maintainer. Closing this as a duplicate once that PR lands is fine.
