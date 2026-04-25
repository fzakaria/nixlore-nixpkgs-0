From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: deprecate fetcherVersion = 1, schedule removal for 26.11
Date: Sat, 25 Apr 2026 08:44:34 +0000
Message-ID: <513215.r4175346424@nixpkgs.nixlore.dev>
In-Reply-To: <513215@nixpkgs.nixlore.dev>
References: <513215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513215#pullrequestreview-4175346424
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this has to be gated by the oldest supported release  at all. We can start warning immediately once this is merged, as 26.05 will not include any packages with `fetcherVersion = 1;` at this rate.
