From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.urllib3: CVE-2026-44432
Date: Fri, 15 May 2026 14:09:36 +0000
Message-ID: <520470.c4460474444@nixpkgs.nixlore.dev>
In-Reply-To: <520470@nixpkgs.nixlore.dev>
References: <520470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520470#issuecomment-4460474444
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to the CHANGELOG it looks like no breaking change and worth backporting 2.7.0: https://github.com/urllib3/urllib3/blob/2.7.0/CHANGES.rst

IMHO not worth to fix this for 25.11?
