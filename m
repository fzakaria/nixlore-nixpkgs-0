From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud32: notify_push broken with sqlite
Date: Thu, 08 Jan 2026 12:40:50 +0000
Message-ID: <476262.c3723699550@nixpkgs.nixlore.dev>
In-Reply-To: <476262@nixpkgs.nixlore.dev>
References: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3723699550
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm strongly against adding any kind of support for sqlite. It should never be used, not even on a very small single user instance. It's only for development purposes and we should maybe consider adding assertions that prevent using sqlite at all.
