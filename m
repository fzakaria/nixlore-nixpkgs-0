From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: patch CVE-2026-130156 and GHSA-cf4p-fcvr-78pp
Date: Fri, 20 Nov 2026 11:10:39 +0000
Message-ID: <590743.c7038041365@nixpkgs.nixlore.dev>
In-Reply-To: <590743@nixpkgs.nixlore.dev>
References: <590743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590743#issuecomment-7038041365
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@connor-grady would you mind handling the backport? I'm not sure if the patches will apply, especially because we're not building from source on 26.05.
If it's too much work, just mark as vulnerable, 26.11 is right around the corner anyway.

I did check that some of the vulns exist in v1.6.0, so we definitely need to do something.
