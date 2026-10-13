From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: use gitMinimal as fallback
Date: Tue, 13 Oct 2026 07:43:17 +0000
Message-ID: <573415.r5500261380@nixpkgs.nixlore.dev>
In-Reply-To: <573415@nixpkgs.nixlore.dev>
References: <573415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573415#pullrequestreview-5500261380
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for submitting this. 

I think the AI-generated fix is overly defensive and hacky. This is actually a very minor change, and we really don't need that many tests just to ensure its supposed ***correctness***.
