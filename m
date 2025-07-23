From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.8.0 -> 0.8.2
Date: Wed, 23 Jul 2025 10:25:34 +0000
Message-ID: <427600.c3106891217@nixpkgs.nixlore.dev>
In-Reply-To: <427600@nixpkgs.nixlore.dev>
References: <427600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427600#issuecomment-3106891217
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think they did escalate; I've been watching the number creep up every PR. The last value I have in my mind is between 930 and 980 rebuilds on Linux, and it's been steadily progressing as each PR passes by.
IIRC, the main source of rebuilds comes from home-assistant depending directly on `uv`.
