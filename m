From: "Crocmagnon" <Crocmagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam.services: fprintd fingerprint authentication fails after suspend/resume due to stale PAM sessions in screen locker
Date: Fri, 15 May 2026 21:36:43 +0000
Message-ID: <432276.c4463821922@nixpkgs.nixlore.dev>
In-Reply-To: <432276@nixpkgs.nixlore.dev>
References: <432276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432276#issuecomment-4463821922
X-GitHub-Login: Crocmagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented the `powerManagement.powerDownCommands` workaround but I'm still having random occurrences where the fingerprint reader doesn't work after waking from sleep. Does that work 100% of the time for you?

I'm on a Framework 13 laptop on nixos stable 25.11.
