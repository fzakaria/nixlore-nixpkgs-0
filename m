From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Tue, 15 Sep 2026 02:32:13 +0000
Message-ID: <543078.c5673790116@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-5673790116
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly Thanks for the pain.

Let me think; maybe I should drop some of abstractions and indirection here to simplify matters. I may have gone too far building out future infrastructure. Don't spend more time on this PR until I clean it up in some way (or confirm we _indeed_ need all this complexity _now_).
