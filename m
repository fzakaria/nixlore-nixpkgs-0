From: "manfredmacx" <manfredmacx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Fri, 20 Feb 2026 07:18:11 +0000
Message-ID: <492249.c3932122357@nixpkgs.nixlore.dev>
In-Reply-To: <492249@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#issuecomment-3932122357
X-GitHub-Login: manfredmacx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @ryand56!

I'll apply all three suggestions:
- Switch to the `finalAttrs` pattern
- Use `tag = "v${finalAttrs.version}"` instead of `rev`
- Retarget to `staging-next` and drop the go version workaround entirely — great to know it already has Go 1.25.7
