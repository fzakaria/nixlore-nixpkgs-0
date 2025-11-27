From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.georss-client: 0.18 -> 0.19
Date: Thu, 27 Nov 2025 19:42:13 +0000
Message-ID: <463829.c3587124768@nixpkgs.nixlore.dev>
In-Reply-To: <463829@nixpkgs.nixlore.dev>
References: <463829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463829#issuecomment-3587124768
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff wrote:
> The xmltodict override was removed with https://github.com/NixOS/nixpkgs/pull/465474 in the meantime.

Rebased this code, changed the `broken` clause on georss-client 19 to require >= 1.0. (Per upstream source).
