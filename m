From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresprite: fix build issue on aarch64-darwin
Date: Fri, 18 Sep 2026 10:23:39 +0000
Message-ID: <564476.c5728665875@nixpkgs.nixlore.dev>
In-Reply-To: <564476@nixpkgs.nixlore.dev>
References: <564476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564476#issuecomment-5728665875
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build failure was introduced in #480060. I checked if any other included packages had a similar failure, but it seems only libresprite is affected on Darwin (Linux does successfully install the thumbnailer files).
