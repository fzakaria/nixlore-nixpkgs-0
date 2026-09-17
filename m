From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-stable: 26.2.5.2 -> 26.8.0.3
Date: Thu, 17 Sep 2026 06:20:12 +0000
Message-ID: <562239.c5709875121@nixpkgs.nixlore.dev>
In-Reply-To: <562239@nixpkgs.nixlore.dev>
References: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239#issuecomment-5709875121
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might have seen this during the failing-test-removal. Once the tests passed, I tried grinding with `--check` to catch it again and try to investigate, then either a couple tens of rounds () were not enough or there is some weirdness making 120 seconds — ~45 seconds into buildphase — not enough of a timeout, and I gave up. Restarting will help; if not, then I want full log and maybe some questions about build directory, and will ask for help with testing fixes. 

(If you have build directory akready, I could try speculative fixes, but we will not know if they help anytime soon…)
