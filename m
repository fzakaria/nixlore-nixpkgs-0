From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo: add mailers option, fix sendmail
Date: Sun, 01 Nov 2026 20:33:32 +0000
Message-ID: <581865.c6563513035@nixpkgs.nixlore.dev>
In-Reply-To: <581865@nixpkgs.nixlore.dev>
References: <581865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581865#issuecomment-6563513035
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation behind using sendmail instead of SMTP? I don't see a point to doing so when SMTP is much simpler and easy to set up, without needing to make all these involved changes.

For me it was, that I would have had to set up an additional noreply address with forgejo as owner, which I didn't want to do. Seemed simpler to me earlier today, also it was solved for gitea already. After that I stopped thinking about motivations to be honest… 

> Also, since this messes with the permissions, it would be nice to have a test that at least checks that the forgejo service can use the sendmail binary, even if we don't test with a full mailserver and everything. Plus, this would need a working sendmail setup, so there should be an assert for it as well, no?

Yes, I agree, good ideas! Can provide both.
