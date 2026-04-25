From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Sat, 25 Apr 2026 22:02:52 +0000
Message-ID: <491337.c4320674819@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#issuecomment-4320674819
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s always an option to override the warning – it’s pretty normal to have more vulnerability warnings on stable when the alternative would be breaking or invasive changes that have been done on unstable. If it was just the EOL I would agree, but the vulnerabilities seem pretty not great.

(Though I agree that we’d need to backport any mass‐rebuild‐level fallout fixes for it to be viable, or else add an exception to Hydra.)
