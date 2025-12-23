From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators.toINI: allow duplicate sections
Date: Tue, 23 Dec 2025 22:33:35 +0000
Message-ID: <473681.c3688134493@nixpkgs.nixlore.dev>
In-Reply-To: <473681@nixpkgs.nixlore.dev>
References: <473681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473681#issuecomment-3688134493
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be gated behind an option on the format?

i.e: `lib.generators.toIni { duplicateSections = true; }`?
