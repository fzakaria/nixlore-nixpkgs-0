From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Mon, 06 Oct 2025 17:11:04 +0000
Message-ID: <447776.c3372900628@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#issuecomment-3372900628
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the note. I mistakenly did not check for any existing update PRs for Alpaca beforehand. Should I close this PR in favor of yours? 🙂

No, this is fine, I will close my PR in favor of yours.

I found what was causing the issue on my machine, I was forcing `pipewire`'s "quantum" to an higher value than the default (which I had previously set to investigate an issue with audio crackling and ultimately forgot about).

The "workaround" to disable the automatic suspension of idle sinks didn't seem to be needed in my case. Did it fix the issue in your case?
