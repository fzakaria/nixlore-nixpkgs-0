From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit
Date: Fri, 05 Jun 2026 07:46:10 +0000
Message-ID: <526476.c4629311151@nixpkgs.nixlore.dev>
In-Reply-To: <526476@nixpkgs.nixlore.dev>
References: <526476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526476#issuecomment-4629311151
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tested & works, fwupd-refresh triggered by the timer:

It appears to me as if the error only triggers if an update is actually performed, if `Metadata is up to date; use --force to refresh again.` I do not see the `Failed to obtain auth` anyway. (Which is not to say this PR does not help, just that your verification may not be sufficient.)
