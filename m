From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Dashboard styles are destroyed after a server restart
Date: Thu, 13 Nov 2025 09:23:38 +0000
Message-ID: <458494.c3526704538@nixpkgs.nixlore.dev>
In-Reply-To: <458494@nixpkgs.nixlore.dev>
References: <458494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458494#issuecomment-3526704538
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like, when the page loads correctly, I get the error with the prerender cache as seen in https://github.com/NixOS/nixpkgs/issues/328621. When the page does not load correctly (no background image etc like you report here), I get no error. They seem mutually exclusive. I have a few theories that I am testing out.
