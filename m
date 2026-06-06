From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: 2.2.0.002 -> 2.3.1.001
Date: Sat, 06 Jun 2026 23:05:13 +0000
Message-ID: <528967.r4443988303@nixpkgs.nixlore.dev>
In-Reply-To: <528967@nixpkgs.nixlore.dev>
References: <528967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528967#pullrequestreview-4443988303
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I appreciate the effort and idea but I don't think this belongs in Nixpkgs and raises a few security concerns.

This exposes all consumers of this package to a potential supply chain attack.

While I'm sure you are a wonderful person and would never do such a thing, doing this allows you (or an attacker who has compromised your account) to potentially inject malicious code into the package downloaded from the URLs that you are maintaining.

Instead, we should be downloading directly from the source/upstream. Given that they do not have stable URLs, we should be downloading from the archive.org URL that directly uses the upstream URL, namely something like `https://web.archive.org/web/20251126200506/https://oss.qu-in.ltd/Labelife/Label_Printer_Driver_Linux.zip`.

Of course, the URL above is likely out of date as it is multiple dates old, but you can see how this can be used properly.
