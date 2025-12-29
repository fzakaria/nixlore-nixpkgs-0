From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: missing imagemagick dependency on linux
Date: Mon, 29 Dec 2025 14:57:21 +0000
Message-ID: <475056.c3696749322@nixpkgs.nixlore.dev>
In-Reply-To: <475056@nixpkgs.nixlore.dev>
References: <475056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475056#issuecomment-3696749322
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a runtime only soft-dependency (as most of the users don't render jxl/heic) plus kitty icat 0.45 handles even more formats by itself. I'm not sure if it's worthy to make it a hard dependency.
