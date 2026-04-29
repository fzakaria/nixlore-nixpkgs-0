From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.optuna
Date: Wed, 29 Apr 2026 03:19:13 +0000
Message-ID: <514622.c4340586954@nixpkgs.nixlore.dev>
In-Reply-To: <514622@nixpkgs.nixlore.dev>
References: <514622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514622#issuecomment-4340586954
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected this to 7714e60c31c4b04d29e2ad3eaf52362a52d8ce04 from https://github.com/NixOS/nixpkgs/pull/513748 (and reverting that commit resolves). cc @GaetanLepage
