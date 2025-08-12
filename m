From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app: 0.9.5 -> 0.10.3
Date: Tue, 12 Aug 2025 03:28:44 +0000
Message-ID: <432663.c3177571008@nixpkgs.nixlore.dev>
In-Reply-To: <432663@nixpkgs.nixlore.dev>
References: <432663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432663#issuecomment-3177571008
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK Gradle requires sandboxing to be disabled, so try passing `--option sandbox false`. That's what got it to build for me in the above, anyways

CC @NixOS/darwin-maintainers
