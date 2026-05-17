From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Sun, 17 May 2026 19:32:29 +0000
Message-ID: <503858.c4472271349@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4472271349
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ibizaman have you tested with dots in attribute names? I see 4df4d2a8eac999e47f973911857b9756281f8273 in the history which explicitly adds this case. It could be good to add a test exercising it and check that it hasn't changed behaviour before/after your change.
