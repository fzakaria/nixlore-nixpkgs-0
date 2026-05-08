From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Fri, 08 May 2026 20:06:30 +0000
Message-ID: <514839.c4409481490@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4409481490
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to propose the following timeline to resolve this:

* until **Tue 2026-05-12 [AoE](https://time.is/Anywhere_on_Earth)**
  * folks affected by the regression test the patch proposed by @rhelmot now included in #514498
  * see if and if yes how upstream responds to the patch proposal (see [svannah#68326](https://savannah.gnu.org/bugs/index.php?68326))
* **Fri 2026-05-15 [AoE](https://time.is/Anywhere_on_Earth)** the latest
  * depending on the response from upstrea and/or test results from #514498, merge ##514498
  * otherwise merge this PR to ensure performance regression is addresse for the…
* **Mon 2026-05-18 07:00** …next planned release branch off as per (#503391)

Is this a viable path forward for folks?

/cc @thiagokokada, @keysmashes, @pSub
