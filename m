From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustical: 0.12.15 -> 0.13.1
Date: Fri, 12 Jun 2026 10:38:56 +0000
Message-ID: <531003.c4690333557@nixpkgs.nixlore.dev>
In-Reply-To: <531003@nixpkgs.nixlore.dev>
References: <531003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531003#issuecomment-4690333557
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if we should assert hard, so we don't get competing settings (the default bind and the enduser host/port). Users will have to adapt their reverse proxy setup.
