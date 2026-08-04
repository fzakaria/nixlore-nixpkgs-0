From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Tue, 04 Aug 2026 00:07:20 +0000
Message-ID: <547612.c5173056488@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#issuecomment-5173056488
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

12.0.0-beta.4 fixed both the proxy and CA issues!

However, we are now getting broken symlinks after `pnpm deploy`. Reported upstream: https://github.com/pnpm/pnpm/issues/13623
