From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Sun, 21 Dec 2025 07:37:58 +0000
Message-ID: <472828.c3678556341@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-3678556341
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is your interpretation of a solution to the requirements, in the current context of how it's usually done in the broader ecosystem.

partial correct.

The requirement is to reliably match vulnerabilities, the way does not matter. If you can not match vulnerabilities because of inadequate data, manual match / adjustment need, .. the CRA is not fulfilled?

The important aspect is reliable matching, which is IMHO just possible with standardized technologies like SPDX or CycloneDX. They e.g. support CPE, PURL and SWID. 

This is e.g. outlined in the "Technical Guideline BSI TR-03183":
https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TR03183/BSI-TR-03183-2_v2_1_0.pdf?__blob=publicationFile&v=5

You require adequate data for them, which is available in nixpkgs but not exposed in a ready-to-use format.

> compliance by checkbox, like many others are trying to push through tooth and nails

Is this really "compliance by checkbox"? There is natural interest once companies may receive fines, because the SBOM - which must be part of their technical documentation - is inaccurate.

https://eur-lex.europa.eu/eli/reg/2024/2847/oj#:~:text=4.%C2%A0%C2%A0%C2%A0The%20supply,whichever%20is%20higher.

> 4.   The supply of incorrect, incomplete or misleading information to notified bodies and market surveillance authorities in reply to a request shall be subject to administrative fines of up to EUR 5 000 000 or, if the offender is an undertaking, up to 1 % of its total worldwide annual turnover for the preceding financial year, whichever is higher.
