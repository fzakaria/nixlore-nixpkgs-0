From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portfolio: use minimal JRE and avoid double wrapping
Date: Mon, 08 Jun 2026 08:18:35 +0000
Message-ID: <527074.c4646700882@nixpkgs.nixlore.dev>
In-Reply-To: <527074@nixpkgs.nixlore.dev>
References: <527074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527074#issuecomment-4646700882
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of the issue: `jdk.localedata` was missing as a dependency, since it was not reported by `jdeps`. The issue with locale-specific formatting should be fixed now.

I'm not sure whether anything else is still missing, but everything I tried so far worked.
