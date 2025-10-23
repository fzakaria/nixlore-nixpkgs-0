From: "mzonski" <mzonski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: fix nvidia support
Date: Thu, 23 Oct 2025 20:41:09 +0000
Message-ID: <453147.c3439066567@nixpkgs.nixlore.dev>
In-Reply-To: <453147@nixpkgs.nixlore.dev>
References: <453147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453147#issuecomment-3439066567
X-GitHub-Login: mzonski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added the fix to my current CoolerControl overlay (used the latest version) and applied the fix from #412720 that you provided. I can confirm it works in the same way as providing the correct paths.

https://github.com/user-attachments/assets/db99fbe3-bfac-43b6-8004-cf386a50304c

You can close this PR if you would like to add it yourself, otherwise I can update this PR with the code that contains the fix, just let me know.
Moreover, I'm planning to create a separate PR to bump CoolerControl to the latest version. Can I tag you for review on that one?
