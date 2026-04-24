From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Fri, 24 Apr 2026 00:30:48 +0000
Message-ID: <498040.c4309561009@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4309561009
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof. The HEAD of this branch is correct for vllm deployment, and I have also included mistral-common as a parent for this request, but github doesn't seem to like to see this pointed to staging instead of master, and we can't point it to master since we have opentelemetry changes unmerged. Thus lots of unnecessary commits

Should I point it to master for now?.. It should be pointed to master anyway, the only reason it is being pointed to staging is that we have opentelemetry changes here, and those do require staging

What a mess...

This PR being pointed to master is not correct, but since it is stacked, pointing it to staging makes github very not happy and it might call lots of reviewers here. Should I mark it as a draft until we sort out the situation with python opentelemetry packages?
