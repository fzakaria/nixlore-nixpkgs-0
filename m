From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix structuredExtraConfig
Date: Wed, 06 Aug 2025 09:24:20 +0000
Message-ID: <431115.c3158570614@nixpkgs.nixlore.dev>
In-Reply-To: <431115@nixpkgs.nixlore.dev>
References: <431115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431115#issuecomment-3158570614
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, we should probably have a backwards compatibility path for this, because people are probably setting `extraStructuredConfig` in their configs, and it will now be silently ignored.
