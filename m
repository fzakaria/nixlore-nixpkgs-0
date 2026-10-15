From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electron: allow use of suid sandbox
Date: Thu, 15 Oct 2026 20:57:31 +0000
Message-ID: <560945.c6202123739@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945#issuecomment-6202123739
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More of an observation, but iirc the SUID sandbox has been on its way out for a while in favor of unprivileged user namespaces. Poking around it's hard to see what the exact status of that is, as all chromium issues I have found for it haven't been updated in years. So I don't quite know what is and is not missing.
