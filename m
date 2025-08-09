From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sat, 09 Aug 2025 18:46:12 +0000
Message-ID: <432020.c3172027553@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#issuecomment-3172027553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, this is not acceptable in nixpkgs. Please use the official repository and add patches as I already mentioned before.
> 
> How about this one?

This looks better, but I guess it won't work, this is my you manually modified the package-lock.json.

I guess you're now missing the patches from upstream to fix it, you can fetch them using fetchpatch.
