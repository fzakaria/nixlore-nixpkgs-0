From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 06 Nov 2026 20:30:42 +0000
Message-ID: <569968.c6694813558@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6694813558
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about `manifest`. It seems like pnpm 11 was doing this and it missing was technically a regression in pnpm 12. So always dropping it for Git dependencies breaks hashes for pnpm 11 FODs.

Any elegant solution ideas?
