From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Tue, 17 Feb 2026 12:57:39 +0000
Message-ID: <491217.c3914567713@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3914567713
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume that the intent here is to allow Darwin builds with `sandbox=strict`?

We have already disabled a number of Sonarr tests that required network access, rather than open up the sandbox. Wouldn't we want to do the same here, or is this a better approach somehow?
