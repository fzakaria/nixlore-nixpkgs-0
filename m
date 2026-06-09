From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: don't check config
Date: Tue, 09 Jun 2026 13:42:12 +0000
Message-ID: <512679.c4660367086@nixpkgs.nixlore.dev>
In-Reply-To: <512679@nixpkgs.nixlore.dev>
References: <512679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512679#issuecomment-4660367086
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I've stolen your suggestion for the commit message's subject line wholesale (and rebased on master because I might as well). Having a config check in an early phase is definitely desirable, but I think it's probably blocked on HAProxy upstream changes to gracefully deal with environmental differences.
