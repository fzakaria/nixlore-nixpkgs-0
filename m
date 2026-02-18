From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: remove useless parentheses
Date: Wed, 18 Feb 2026 14:44:34 +0000
Message-ID: <491386.c3921233699@nixpkgs.nixlore.dev>
In-Reply-To: <491386@nixpkgs.nixlore.dev>
References: <491386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491386#issuecomment-3921233699
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can already enable it with an override: `spectacle.override { tesseractLanguages = [ "eng" "rus" ]; )` or similar.
