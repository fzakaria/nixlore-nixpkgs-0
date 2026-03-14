From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-03-07
Date: Sat, 14 Mar 2026 11:19:09 +0000
Message-ID: <497493.c4060311407@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493#issuecomment-4060311407
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aqrln `prisma-engines_6` is broken: https://hydra.nixos.org/build/323470067
Probably due to rust update?

EDIT: patching the `metrics` dependency to use 0.23.1 instead of 0.23.0 should fix the issue: https://github.com/metrics-rs/metrics/commits/metrics-v0.23.1/
