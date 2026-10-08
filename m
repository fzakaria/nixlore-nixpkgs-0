From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Thu, 08 Oct 2026 19:53:10 +0000
Message-ID: <564651.c6067874675@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6067874675
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI performance stats seem to show a very small decrease in performance: https://github.com/NixOS/nixpkgs/actions/runs/37760343528?pr=564651. Assuming I'm understanding the stats right I think this would be worth it, given (thanks to you!) they're steadily moving towards being on by default everywhere.
