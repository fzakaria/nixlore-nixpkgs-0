From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Tue, 09 Jun 2026 10:34:33 +0000
Message-ID: <525313.c4658893781@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-4658893781
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every other commit than `ghidra: build sevenzipjbinding on aarch64-darwin` is for fixing aarch64-darwin build in a sandbox (since it was failing in https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-4643800228 and https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-4649152603)

Tested again locally on my machine and Ghidra runs fine and doesn't require Rosetta 2 to run

https://github.com/user-attachments/assets/b5a31bf1-32a5-4594-b1a5-cee13bbfd103

https://github.com/user-attachments/assets/dda8c9e5-886d-48a6-bed4-80ab9307389d

https://github.com/user-attachments/assets/c2c95e96-fc50-455e-969b-fbdfb048344d

https://github.com/user-attachments/assets/3384c13f-782e-41b2-ae69-1f82744c0005
