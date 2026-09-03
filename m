From: "Sisuthros" <Sisuthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Thu, 03 Sep 2026 14:59:22 +0000
Message-ID: <472828.c5527675643@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-5527675643
X-GitHub-Login: Sisuthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A date-level clarification that may take some pressure out of this thread, because the two deadlines in play are fifteen months apart.

What starts on 11 September 2026 (the 11th, not the 12th) is Article 14 only: the duty for a manufacturer to report an actively exploited vulnerability or a severe incident in their own product. Early warning within 24 hours of becoming aware, notification within 72 hours, final report within 14 days of a corrective measure being available, all through ENISA's Single Reporting Platform. The trigger is evidence of active exploitation of your shipped product, not the existence of an unmatched CVE somewhere in your dependency tree.

What starts on 11 December 2027, the general date in Article 71, is everything else, including the SBOM requirement in Annex I Part II(1) and the vulnerability-handling essential requirements this thread is mostly about. The BSI TR-03183 identifier discussion is real, but it is a 2027 conformity problem rather than a September 2026 blocker.

So "European companies cannot use nixpkgs after September 2026" does not follow. What a company shipping on nixpkgs has to be able to do by September is narrower: notice that something in their product is being actively exploited, record who made that call and when, and file three reports on time. Dependency-level CVE matching helps with the noticing, but no identifier scheme is legally mandated for it, and the Commission guidance published on 2026-07-27 (section 9 covers reporting) does not change that.

For the 2027 matching problem, the tracker @arianvp mentioned (https://tracker.security.nixos.org/) plus OSV aliases, as @yyovil suggests, look like the practical substrate. CPE completeness of upstream CVE data is broken for everyone and not just for nixpkgs, and Article 13 requires due diligence rather than a particular identifier standard.
