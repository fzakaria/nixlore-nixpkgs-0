From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {findutils,gnumake,gzip,less}: adopt, cleanup
Date: Tue, 30 Dec 2025 04:48:53 +0000
Message-ID: <474210.c3698308437@nixpkgs.nixlore.dev>
In-Reply-To: <474210@nixpkgs.nixlore.dev>
References: <474210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474210#issuecomment-3698308437
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 Please test your changes first. The updateScripts for findutils and gzip don't even evaluate. Please either fix or revert as it is blocking the update bot from ingesting new packages with updateScripts.
