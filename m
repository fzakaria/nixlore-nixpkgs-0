From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.openai-agents: 0.22.0 -> 0.25.0
Date: Tue, 17 Nov 2026 18:50:58 +0000
Message-ID: <589427.c6957672570@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427#issuecomment-6957672570
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I missed that. But until `urllib3` lands, `openai-agents` will remain broken. It is already broken, it will be just broken for a different reason.

Should I drop `urllib3` and chage the target to `python-updates` then, @whispersofthedawn?
