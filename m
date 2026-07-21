From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Tue, 21 Jul 2026 12:46:38 +0000
Message-ID: <533325.c5034189123@nixpkgs.nixlore.dev>
In-Reply-To: <533325@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#issuecomment-5034189123
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR to use patch instead of disabling fortification. Seems to not crash anymore.
