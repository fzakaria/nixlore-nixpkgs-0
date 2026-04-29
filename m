From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-25.11] libraw: 0.21.4 -> 0.22.1
Date: Wed, 29 Apr 2026 16:37:15 +0000
Message-ID: <514063.c4345657033@nixpkgs.nixlore.dev>
In-Reply-To: <514063@nixpkgs.nixlore.dev>
References: <514063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514063#issuecomment-4345657033
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting 0.22 feels indeed tricky to me due to the potentially breaking changes. But then the questions remains on what to do with the CVEs... I don't know if their patches apply cleanly.

At least if the tests pass, imagemagick has its fixes backported. I don't know if there was any fallout on unstable by this change?!
