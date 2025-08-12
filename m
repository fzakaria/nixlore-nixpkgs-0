From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.18 -> 0.6.22
Date: Tue, 12 Aug 2025 13:06:52 +0000
Message-ID: <433087.c3179261359@nixpkgs.nixlore.dev>
In-Reply-To: <433087@nixpkgs.nixlore.dev>
References: <433087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433087#issuecomment-3179261359
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @codgician
> 
> Did you test if the issue from #430433 is happening here as well?

Hi @74k1, thanks for bringing this to attention!

From my understanding above issue is caused by the open-webui module and not the open-webui package itself. I personally use PostgreSQL for my locally hosted Open-WebUI instance so I am not directly affected. 

I'd happy to help looking into whether we can add this scenario into the tests of open-webui in a few days if available. Not sure if we could first focus on version bumping specifically for this PR?
