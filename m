From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add podocarp/speedtest_exporter package and module
Date: Fri, 08 May 2026 01:50:04 +0000
Message-ID: <514624.c4402649128@nixpkgs.nixlore.dev>
In-Reply-To: <514624@nixpkgs.nixlore.dev>
References: <514624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514624#issuecomment-4402649128
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli It's just a wrapper around this package https://github.com/showwin/speedtest-go/ , see
[main.go](https://github.com/danopstech/speedtest_exporter/blob/main/internal/exporter/exporter.go), which has commits from 7 months ago. It's so simple that it could entirely be deemed "feature complete" but I understand the concern. Perhaps I'll look into some of the issues and PRs in my fork, since I personally use it and find it somewhat useful.
