From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Mon, 06 Oct 2025 17:17:41 +0000
Message-ID: <447776.c3372932710@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#issuecomment-3372932710
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "workaround" to disable the automatic suspension of idle sinks didn't seem to be needed in my case. Did it fix the issue in your case?

It fixed it in my case, but now I understand we had slightly different "audio cutting out" issues.
Anyway in my case it's a workaround for the general wireplumber default config on NixOS, and it's already discussed in the wiki, so I don't think we need to add anything else here. 🙂
