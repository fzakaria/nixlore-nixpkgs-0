From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stac-validator: fix pyproject name
Date: Thu, 15 Oct 2026 18:53:17 +0000
Message-ID: <547349.c6199845096@nixpkgs.nixlore.dev>
In-Reply-To: <547349@nixpkgs.nixlore.dev>
References: <547349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547349#issuecomment-6199845096
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uuuh
https://pypi.org/project/stac-validator/
https://pypi.org/project/stac-valid/

ah, their readme clearly states that the project was renamed, so this must have been intentional. 


Please change the pname and attrpath (leaving a alias behind) to align with the pyproject file.
