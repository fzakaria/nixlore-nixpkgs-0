From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 11 Oct 2026 09:27:22 +0000
Message-ID: <571548.c6107580206@nixpkgs.nixlore.dev>
In-Reply-To: <571548@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#issuecomment-6107580206
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you prefer to pull from the distributed binary instead of building from source?
Do not hesitate to stall my draft PR building from source; it is here precisely for that. (Also be careful because the distributed binary includes an API key; they may not be MIT licensed, which is still not handled in my PR.) 

The doc says: 
> Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.

https://github.com/NixOS/nixpkgs/blob/af1f444992b6a87aa532eac5f10e967242d49dd9/pkgs/README.md#quick-start-to-adding-a-package
