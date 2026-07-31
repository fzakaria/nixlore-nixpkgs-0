From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 31 Jul 2026 10:14:02 +0000
Message-ID: <503858.c5141788876@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-5141788876
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a great idea. I'll have to think about how to implement this. But currently the config stays forever.

maybe an alternative there seems like [openbao agent templates](https://openbao.org/docs/agent-and-proxy/agent/template/). that could be at the same level as (i.e. competing with) rather than complementing the approach here, but if so, i would argue say contracts could allow people to plug in whichever solution they would deem better suited to their use-case.

but yeah, i agree if that was pre-existing then this PR shouldn't have to solve that.
