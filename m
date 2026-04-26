From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sun, 26 Apr 2026 16:59:37 +0000
Message-ID: <511070.c4322536419@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4322536419
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that’s a reasonable take. I’m going to close this for now. If it turns out to be a widespread problem, we can reconsider. I’m currently building libiconv-115.100.1, which shows some changes related to invalid characters. Maybe we’ll get lucky, and Apple will have fixed the issue for us, but let’s take a wait and see approach.
