From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Sat, 07 Mar 2026 15:38:53 +0000
Message-ID: <484792.c4016724939@nixpkgs.nixlore.dev>
In-Reply-To: <484792@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#issuecomment-4016724939
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's OOM again this is a pretty annoying issue that should be fixed tbh. My laptop can't handle building hipblaslt :(

About the OOMs: hipblaslt's tensilelite build system needs a rewrite or significant rearchitecture, upstream are working on it but no timeline, I've done the best that I can with the resources I have available in the patch set we carry.  

I'm sorry about the trouble it causes.
