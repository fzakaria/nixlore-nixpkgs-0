From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No cache for popular packages like firefox-devedition/thunderbird/krita
Date: Sun, 30 Nov 2025 17:38:29 +0000
Message-ID: <466610.c3592927666@nixpkgs.nixlore.dev>
In-Reply-To: <466610@nixpkgs.nixlore.dev>
References: <466610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466610#issuecomment-3592927666
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `cudaSupport = true` is the issue, it changes krita's dependencies (not sure which) so it requires rebuild and that's expected. 2 options I know is to
1. Install krita from a nixpkgs that don't have `cudaSupport = true` set
2. Add additional binary cache (krita is recently added there in #458013 , you can find more details in the discourse link there)
