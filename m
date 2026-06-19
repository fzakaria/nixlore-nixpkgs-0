From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: handle socket-activated Accept=yes services
Date: Fri, 19 Jun 2026 14:30:31 +0000
Message-ID: <533309.r4533574206@nixpkgs.nixlore.dev>
In-Reply-To: <533309@nixpkgs.nixlore.dev>
References: <533309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533309#pullrequestreview-4533574206
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this on the machine with the issue I reported this on, and can confirm the activation did not fail. The old instance got stopped, and a new one did spawn as soon as my client reconnected.

Reviewed-by: flokli <flokli@users.noreply.github.com>
