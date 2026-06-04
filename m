From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Thu, 04 Jun 2026 12:31:58 +0000
Message-ID: <519077.c4622157770@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4622157770
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't have access to a aarch64-darwin builder.  
My understanding is that autoPatchElfHook isn't available for darwin, so the build cannot work at the moment.  
Also, OldUnreal provides a different patch for darwin: https://github.com/OldUnreal/UT2004Patches/releases/tag/3374-preview-17.     
For now I would suggest to move forward with the Linux package make it work for darwin afterwards.
