From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Thu, 05 Feb 2026 10:18:52 +0000
Message-ID: <472828.c3852572101@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-3852572101
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The requirement also is not limited to CPEs and PURLs. For example, other identifiers fulfilling those requirements can be sufficient.

The requirement is to match vulnerabilities, the way how to achieve this / which identifier to use is implementation detail.

Once the identifier is not known to be correct, it must not get included - so from the other angle: just include identifier which are known to be correct. Once no identifier is included anymore, you can not match vulnerabilities.

@samueldr How do you want to match CVE which do not include a CPE but just a PURL instead? The CVE spec allows setting PURL only.
