From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: update source repository location & add maintainer
Date: Fri, 28 Nov 2025 10:16:10 +0000
Message-ID: <465882.c3588698770@nixpkgs.nixlore.dev>
In-Reply-To: <465882@nixpkgs.nixlore.dev>
References: <465882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465882#issuecomment-3588698770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the module name is still the same. https://github.com/gitleaks/gitleaks/blob/master/go.mod#L1

If they update module name, `versionCheckHook` will fail.
