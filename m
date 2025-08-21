From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.7+6 -> jdk-21.0.8+9
Date: Thu, 21 Aug 2025 19:40:42 +0000
Message-ID: <432442.c3211854366@nixpkgs.nixlore.dev>
In-Reply-To: <432442@nixpkgs.nixlore.dev>
References: <432442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432442#issuecomment-3211854366
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So probably doesn't affect too many Nixpkgs components if any at all.

There were 3 highs (CVE-2025-30749, CVE-2025-50106, CVE-2025-50059) and a medium CVE (CVE-2025-30754) relating to 21.0.7, I just picked the first one on the list. 

The company I work for has a policy of addressing "high" vulnerabilities within a week of when a fixed version is available, I personally recognize the risks are often theoretical, but I have to make an attempt.  

Anyway thanks for taking the time to review the new PR. 🍻
