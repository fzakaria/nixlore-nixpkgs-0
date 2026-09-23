From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 23 Sep 2026 08:14:31 +0000
Message-ID: <564869.r5288475047@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#pullrequestreview-5288475047
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran in this same issue, is there a reason why this is still a draft?

The problem seems to have been caused by commit https://github.com/NixOS/nixpkgs/commit/2571105e58740a5f9cec0fddaaafdcc1c6fce020#diff-ba34669cfc8df8bcc99cf625f0e24044f67af9fe58d20d6e9f3452dfc9f6e663, where the number of lines in the first hunk was changed without changing the offsets, so I assume `patch` tries to read the next hunk from line 13 (which is empty) and ignores the rest of the file.

Works on my machine

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
