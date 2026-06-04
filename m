From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Thu, 04 Jun 2026 06:56:27 +0000
Message-ID: <526277.c4619768367@nixpkgs.nixlore.dev>
In-Reply-To: <526277@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#issuecomment-4619768367
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW you can avoid the C compile dance by just explicitly doing wrapQtApp on a bash script or whatever.
