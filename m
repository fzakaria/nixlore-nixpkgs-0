From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sun, 23 Aug 2026 20:14:44 +0000
Message-ID: <487367.c5388231457@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5388231457
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just much more convenient to have the embedded IdP when you run netbird fully managed with NixOS. Else you need to also configure another external IdP software

In my current containerized setup I also use the internal IdP but then include my PocketID instance. I deactivated internal authentication mechanism, so I get directly redirected there for SSO.

I agree, that keeping to that structure (and therefore close to upstream's default deployment) is favorable.
