From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha-theme-admin: 2.0.4 -> 2.2.4
Date: Wed, 24 Jun 2026 01:16:22 +0000
Message-ID: <533627.c4785000847@nixpkgs.nixlore.dev>
In-Reply-To: <533627@nixpkgs.nixlore.dev>
References: <533627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533627#issuecomment-4785000847
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How long are we expecting the lockfile issue to persist? Having to have a huge custom update script just to workaround the issue seems, wasteful..

I agree with you. I created a [PR](https://github.com/nezhahq/admin-frontend/pull/168) to fix this issue (in zh), but unfortunately it was rejected for security reasons. They said they would address it **later**.

To be honest, it’s necessary for us to upgrade this frontend because nezha has significantly changed its API behavior (like CSRF). As a result, that package is nearly broken.
