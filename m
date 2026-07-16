From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsign: 7.4 -> 7.5
Date: Thu, 16 Jul 2026 16:41:25 +0000
Message-ID: <542601.r4715844895@nixpkgs.nixlore.dev>
In-Reply-To: <542601@nixpkgs.nixlore.dev>
References: <542601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542601#pullrequestreview-4715844895
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review on Fedora 45 x64 with no issues.
Did a signature of a windows .exe using yubikey PIV succesfully: `jsign --storetype PIV --storepass FOOOBAAR --tsaurl http://ts.ssl.com --tsmode RFC3161 foo.exe`

Minor changes upstream only

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
