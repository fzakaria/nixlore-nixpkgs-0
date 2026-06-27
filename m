From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Sat, 27 Jun 2026 05:00:18 +0000
Message-ID: <535889.c4815318387@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4815318387
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the actual CVEs have been around for a month. We just didn't take care of them soon enough in the security tracker.

Either way, I don't think an older issue would have helped here, as the only way people notice these things is by breaking glass.

If pnpm was exclusively used within nixpkgs, I'd also be more lenient on marking packages as insecure. But it is often used in dev shells as well, so it's definitely a good idea to mark it as insecure this way.
