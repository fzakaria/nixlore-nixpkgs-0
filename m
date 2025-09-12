From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pdf2htmlex: init at 0.18.8.rc1"
Date: Fri, 12 Sep 2025 11:57:52 +0000
Message-ID: <442351.r3216332897@nixpkgs.nixlore.dev>
In-Reply-To: <442351@nixpkgs.nixlore.dev>
References: <442351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442351#pullrequestreview-3216332897
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It also vendors a 6+ years outdated version of PDF.js, which also had its fair share of CVEs: https://www.cve.org/CVERecord/SearchResults?query=pdf.js

Edit: Seems pdfjs might not be in the code path anymore, it has the stubs but it seemingly does not get populated. Still not great, but there might not be security issues with that, at least.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
