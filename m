From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: update nodeModulesPath condition for Darwin platform
Date: Mon, 20 Jul 2026 13:56:10 +0000
Message-ID: <543825.c5023053398@nixpkgs.nixlore.dev>
In-Reply-To: <543825@nixpkgs.nixlore.dev>
References: <543825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543825#issuecomment-5023053398
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU it's specific to darwin systems, since the original path change for when asar packaging was disabled was also specific to darwin systems. This PR just adds an upper version limit for when to apply the asar-disabled path change.
