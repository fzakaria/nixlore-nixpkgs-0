From: "stephsi" <stephsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.12.0 -> 0.14.0
Date: Sun, 16 Aug 2026 07:28:20 +0000
Message-ID: <547994.c5306321643@nixpkgs.nixlore.dev>
In-Reply-To: <547994@nixpkgs.nixlore.dev>
References: <547994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547994#issuecomment-5306321643
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @KarlEricsson 

Thanks for reporting this issue, which seems to be caused by not setting `HOME` for specific tests.
I provided an upstream fix that got merged today (https://github.com/1broseidon/ketch/pull/42)
Hopefully this fixes the issue for the next released version.

For now, I would merge this version update.
