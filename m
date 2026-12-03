From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: add checks
Date: Thu, 03 Dec 2026 13:02:31 +0000
Message-ID: <596102.c7379224981@nixpkgs.nixlore.dev>
In-Reply-To: <596102@nixpkgs.nixlore.dev>
References: <596102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596102#issuecomment-7379224981
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#592082 is now merged. Unfortunately a plain rebase isn't enough, because GitHub merges without a conflict but pythonRelaxDeps would then be defined twice. Please drop the line.
