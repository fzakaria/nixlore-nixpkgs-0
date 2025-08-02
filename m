From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Sat, 02 Aug 2025 06:01:30 +0000
Message-ID: <429967.c3146253038@nixpkgs.nixlore.dev>
In-Reply-To: <429967@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#issuecomment-3146253038
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running prosody on a VPS and tried to deploy it based on this prosody-13 branch. I configured it exactly as in the NixOS test but I get an evaluation error: `error: The option 'services.prosody.httpFileShare.http_host' was accessed but has no value defined. Try setting the option.`
