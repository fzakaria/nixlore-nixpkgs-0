From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: init at 140.11.0esr-bb23
Date: Sun, 14 Jun 2026 20:11:13 +0000
Message-ID: <528210.c4702915207@nixpkgs.nixlore.dev>
In-Reply-To: <528210@nixpkgs.nixlore.dev>
References: <528210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528210#issuecomment-4702915207
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A web-browser is clearly security critical, duh.

Betterbird is not a web browser, but it sure does contain one. And even if it didn't, viewing emails is a large attack surface. And easily targeted!

Matt, I appreciate you re-opening the PR and going to bat, but while I may not like the result, I can't argue with the logic. The rule applies to Firefox, I think it only makes sense that it applies to Thunderbird and Betterbird as well. I haven't researched it, but I wouldn't be surprised if vulns in firefox have a better than even chance of applying to thunderbird (and thus betterbird).
