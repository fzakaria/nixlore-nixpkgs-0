From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2docx: fix license
Date: Fri, 18 Sep 2026 12:26:01 +0000
Message-ID: <564166.c5729956784@nixpkgs.nixlore.dev>
In-Reply-To: <564166@nixpkgs.nixlore.dev>
References: <564166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564166#issuecomment-5729956784
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Thanks! Here's the [script](https://gist.github.com/AlexAntonik/d29e886f9adec4382ae6e4f09dcfe4d1).

The results are pretty noisy, but with some additional manual filtering, Its about ~40% true positive. Beyond that, it's pretty much a manual job - I went through the first 12 cases and found that things can get quite ambiguous.

I'm planning to gradually check the list a bit every day, which should get me through in ~2 months.
P.S. Opened tracking issue - https://github.com/NixOS/nixpkgs/issues/564638
