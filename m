From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usrsctp: make unused-but-set-variable non-fatal for gcc 16
Date: Sun, 26 Jul 2026 12:04:46 +0000
Message-ID: <537391.c5083387035@nixpkgs.nixlore.dev>
In-Reply-To: <537391@nixpkgs.nixlore.dev>
References: <537391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537391#issuecomment-5083387035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it use Werror or Wno-error? The PR message and the comment say different things.

IMO Werror should just be removed if it is that.
