From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut, losslesscut-bin: update to 3.70.2
Date: Wed, 25 Nov 2026 07:48:53 +0000
Message-ID: <592557.c7156282087@nixpkgs.nixlore.dev>
In-Reply-To: <592557@nixpkgs.nixlore.dev>
References: <592557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592557#issuecomment-7156282087
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's super important to keep electron up to date for losslesscut, it's not parsing untrusted html/js. I wish we could remove the security warning, but we can't really. So lack of a backport doesn't seem a huge issue.

> I am uncertain whether our users would prefer a newer losslesscut-bin version or a consisstent losslesscut and losslesscut-bin version.

In my ideal world, losslesscut-bin would just be removed, and this question would no longer be relevant.
