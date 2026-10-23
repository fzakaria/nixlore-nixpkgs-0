From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Fri, 23 Oct 2026 15:30:18 +0000
Message-ID: <568572.c6368491817@nixpkgs.nixlore.dev>
In-Reply-To: <568572@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#issuecomment-6368491817
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, CI failed because a GitHub API request returned a 502 error. Now that I've rebased, CI is happy. As mentioned above, the standard `buildGoModule` phases don't seem to work here.
