From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.0 -> 0.11.3
Date: Wed, 06 Aug 2025 13:39:22 +0000
Message-ID: <431380.c3160224221@nixpkgs.nixlore.dev>
In-Reply-To: <431380@nixpkgs.nixlore.dev>
References: <431380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431380#issuecomment-3160224221
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why I am being pinged. The failure looks Darwin-only so I expect this was tested on Linux per the checklist. Ideally people would wait for ofborg but that has had a lot of issues lately, or else ping darwin-maintainers before merging if there are issues on Darwin, but many packages don't have maintainers with access to Darwin machines. If this package working on Darwin matters to you I'd suggest volunteering to help maintain it. I do agree that immediate self-merging is not ideal for updates that aren't security-critical, unless there's an established workflow in place like for kernels and some browsers. But again not really sure what you want me to do here, this seems like a matter to discuss with @prusnak?
