From: "MarkusKramer" <MarkusKramer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: only first page is scanned from feeder.
Date: Wed, 07 Jan 2026 19:16:39 +0000
Message-ID: <473574.c3720385606@nixpkgs.nixlore.dev>
In-Reply-To: <473574@nixpkgs.nixlore.dev>
References: <473574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473574#issuecomment-3720385606
X-GitHub-Login: MarkusKramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, I've the same issue also with skanlite. It seems to be a bug in sane backend 1.4.0.
Apparently, it's already fixed https://gitlab.com/sane-project/backends/-/merge_requests/883 but the fix is not released yet. The bug ticket mentions a workaround.
