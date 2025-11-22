From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing runtime geo deps
Date: Sat, 22 Nov 2025 14:13:18 +0000
Message-ID: <464007.c3566747260@nixpkgs.nixlore.dev>
In-Reply-To: <464007@nixpkgs.nixlore.dev>
References: <464007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464007#issuecomment-3566747260
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether the deps should be under withWebKit or not given that location picker is webkit-based but generally the geolocation code isn't webkit-based and _theoretically_ could be used without webkit in the future... geocode-glib does HTTP requests via libsoup what requires gapps hook and glib-networking.
