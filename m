From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.purpose: "Failed to load the configuration page for this action: module SSO.OnlineAccounts is not installed"
Date: Fri, 23 Jan 2026 08:43:41 +0000
Message-ID: <482963.c3789090841@nixpkgs.nixlore.dev>
In-Reply-To: <482963@nixpkgs.nixlore.dev>
References: <482963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482963#issuecomment-3789090841
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That requires libaccounts-sso, which is deprecated and requires extensive patching on Qt6. I don't think we can do much here.
