From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nlopt: 2.10.0 -> 2.10.1
Date: Tue, 17 Feb 2026 16:53:17 +0000
Message-ID: <491435.c3915868922@nixpkgs.nixlore.dev>
In-Reply-To: <491435@nixpkgs.nixlore.dev>
References: <491435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491435#issuecomment-3915868922
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is acceptable for backport after all @SuperSandro2000 
The `withDocs` argument defaults to false, which means docs are by default no longer built.
Or is that irrelevant?
