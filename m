From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 12 Mar 2026 02:30:02 +0000
Message-ID: <492341.c4043473739@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4043473739
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh man, I'm so sorry for the noise -- after looking through the segfault and debugging with gdb I eventual figured it out... that crash is just due to my firewall.

I must already have the port open required for pairing, just not for streaming. As soon as I shut down the firewall, I was immediately able to stream the song to my Apple TV!

Thanks for your work on this PR! Wish I had figured this out a few weeks ago 😆
