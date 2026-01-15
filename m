From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: patch tests for Python 3.14
Date: Thu, 15 Jan 2026 17:50:25 +0000
Message-ID: <480424.c3756136458@nixpkgs.nixlore.dev>
In-Reply-To: <480424@nixpkgs.nixlore.dev>
References: <480424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480424#issuecomment-3756136458
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this just a test failure? Not sure if that warrants setting `disabled`.

@dotlambda Good point. Looking through their issues, the code isn't set up to test async all that well. I've changed to disabling tests under python 3.14.
