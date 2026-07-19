From: "tbracquart" <tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 19:48:45 +0000
Message-ID: <543442.c5017142763@nixpkgs.nixlore.dev>
In-Reply-To: <543442@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#issuecomment-5017142763
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review!

I've addressed all the points: simplified the descriptions, removed the
test (since it was only testing the firewall module rather than
kdeconnect itself), and squashed the formatting fix into the main
commit.

I also fixed the module so `enable` and `openFirewall` are truly
independent — the firewall now opens regardless of whether the package
itself is installed, which was the actual use case I had in mind for
this option.
