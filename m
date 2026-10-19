From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn1scc: init at 4.9.28.0
Date: Mon, 19 Oct 2026 18:43:43 +0000
Message-ID: <575640.c6274621852@nixpkgs.nixlore.dev>
In-Reply-To: <575640@nixpkgs.nixlore.dev>
References: <575640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575640#issuecomment-6274621852
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance we can add a simple test? Maybe something like:
> 
> ```
>   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
> ```

I have added two tests. One with the version passthru and another small integration test that checks whether the output of this meta compiler is accepted by gcc as a valid C program.
