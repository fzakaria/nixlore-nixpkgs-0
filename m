From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{pcre-light,regex-pcre}: mark broken
Date: Sat, 31 Oct 2026 21:18:59 +0000
Message-ID: <581507.c6549269401@nixpkgs.nixlore.dev>
In-Reply-To: <581507@nixpkgs.nixlore.dev>
References: <581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581507#issuecomment-6549269401
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thank you! Stumbled over this myself just now.

Please enter a line into our "broken.yaml" file and run regenerate-hackage-packages.sh. I fear, thought, that the script is broken unless you run it with "--fast".
