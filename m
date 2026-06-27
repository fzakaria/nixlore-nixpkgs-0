From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sat, 27 Jun 2026 21:37:28 +0000
Message-ID: <536109.c4821981382@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109#issuecomment-4821981382
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only know of `overridePythonAttrs` and `overrideRocqAttrs` and I assumed these are kept for legacy reasons. Many things are already using `extendMkDerivation` and `overrideAttrs` often does the job.
