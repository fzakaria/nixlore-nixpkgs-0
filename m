From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: remove deprecated useHardenedMalloc
Date: Thu, 30 Oct 2025 14:40:02 +0000
Message-ID: <453988.c3468362067@nixpkgs.nixlore.dev>
In-Reply-To: <453988@nixpkgs.nixlore.dev>
References: <453988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453988#issuecomment-3468362067
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c4patino it is technically a breaking change, albeit one for a long deprecated feature. Thus I did not intend to backport this change to 25.05. Instead I will do backports manually for the rest of 25.05's lifecycle.
