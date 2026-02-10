From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 16:24:20 +0000
Message-ID: <489040.c3879063914@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#issuecomment-3879063914
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, claude debugged the issue and wrote the fix, I'm not really versed in JS ecosystem things so maybe we should wait for someone else to review, but overall it seemed sensible to me.

Disclaimer: Claude also helped me to debug and reach eventually #488109 :). I didn't imagine these dependencies could exist also directly in `package.json`.
