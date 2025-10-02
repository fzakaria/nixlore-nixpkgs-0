From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Thu, 02 Oct 2025 12:18:15 +0000
Message-ID: <447604.c3360933944@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3360933944
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm `patchShebangs` did fix the initial build errors but at least on my local machine, it OOMs when building `toolkit/library`, which glide does not modify...

I ended up fixing it by disabling LTO... not sure what the actual underlying cause was.
